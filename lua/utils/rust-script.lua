-- rust-script support: linting + LSP for single-file rust-script files.
--
-- A rust-script file (.rs starting with `#!/usr/bin/env rust-script` and an
-- inline `cargo` dependency block) is not part of a Cargo project, so the
-- default rust-analyzer (rooted at the git dir) cannot resolve its deps.
-- This module provides:
--   * a custom nvim-lint clippy linter (M.clippy_linter)
--   * a dedicated rust_analyzer_script client per buffer (M.start_ra)
--   * suppression of the git-rooted client's diagnostics (M.suppress_main_ra_diagnostics)

local M = {}

local SHEBANG_PATTERN = "^#!.*rust%-script"

--- Whether the buffer is a rust-script file (shebang on the first line).
--- @param bufnr integer
--- @return boolean
function M.is_rust_script(bufnr)
    local first = vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] or ""
    return first:match(SHEBANG_PATTERN) ~= nil
end

-- =========================================
-- clippy linter (nvim-lint)
-- =========================================
-- Self-contained variant of nvim-lint's builtin clippy parser, but matching
-- diagnostics by ABSOLUTE path: cargo always emits absolute file names, and
-- the builtin parser's relative-path match fails whenever the script lives
-- under Neovim's cwd.

local clippy = require("lint.linters.clippy")

local clippy_severities = {
    error = vim.diagnostic.severity.ERROR,
    note = vim.diagnostic.severity.INFO,
    warning = vim.diagnostic.severity.WARN,
    help = vim.diagnostic.severity.HINT,
}

local function clippy_collect(diagnostics, file_name, item)
    for _, span in ipairs(item.spans or {}) do
        if span.file_name == file_name then
            local message = item.message
            if span.suggested_replacement ~= nil and span.suggested_replacement ~= vim.NIL then
                message = message .. "\nSuggested replacement:\n\n" .. tostring(span.suggested_replacement)
            end
            table.insert(diagnostics, {
                lnum = span.line_start - 1,
                end_lnum = span.line_end - 1,
                col = span.column_start - 1,
                end_col = span.column_end - 1,
                severity = clippy_severities[item.level],
                source = "clippy",
                message = message,
            })
        end
    end
    for _, child in ipairs(item.children or {}) do
        clippy_collect(diagnostics, file_name, child)
    end
end

M.clippy_linter = vim.tbl_extend("force", clippy, {
    cmd = vim.fn.stdpath("config") .. "/scripts/rust-script-clippy",
    args = {},
    append_fname = true, -- nvim-lint appends the script path as $1
    ignore_exitcode = true, -- clippy exits non-zero when it finds errors
    parser = function(output, bufnr)
        local diagnostics = {}
        -- absolute path of the buffer being linted
        local file_name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ":p")
        for _, line in ipairs(#output > 0 and vim.split(output, "\n") or {}) do
            local item = line ~= "" and vim.json.decode(line) or {}
            if item and item.reason == "compiler-message" then
                clippy_collect(diagnostics, file_name, item.message)
            end
        end
        return diagnostics
    end,
})

-- =========================================
-- Dedicated rust-analyzer client (completion/hover for script deps)
-- =========================================

--- Start a dedicated rust_analyzer client rooted at the Cargo project that
--- `rust-script -p` generates, giving full completion/hover for the script's
--- dependencies. No-op for non-rust-script buffers or if already attached.
--- @param bufnr integer
--- @param settings table rust-analyzer settings (shared with the main client)
function M.start_ra(bufnr, settings)
    if not M.is_rust_script(bufnr) then
        return
    end
    local fname = vim.api.nvim_buf_get_name(bufnr)
    if fname == "" then
        return
    end
    -- Already attached?
    if #vim.lsp.get_clients({ bufnr = bufnr, name = "rust_analyzer_script" }) > 0 then
        return
    end

    local result = vim.system({ "rust-script", "-p", fname }, { text = true }):wait()
    if result.code ~= 0 or not result.stdout or result.stdout == "" then
        vim.notify("rust-script -p failed for " .. fname, vim.log.levels.WARN)
        return
    end
    local projdir = vim.trim(result.stdout)

    local client_id = vim.lsp.start({
        name = "rust_analyzer_script",
        cmd = { "rust-analyzer" },
        root_dir = projdir,
        settings = settings,
    }, { bufnr = bufnr })

    if not client_id then
        vim.notify("Failed to start rust_analyzer_script for " .. fname, vim.log.levels.WARN)
        return
    end

    -- Suppress diagnostics from the git-rooted rust_analyzer on this buffer so
    -- only the project-rooted script client publishes them (no duplicates).
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr, name = "rust_analyzer" })) do
        M.suppress_main_ra_diagnostics(client, bufnr)
    end
end

--- Suppress the git-rooted rust_analyzer's diagnostics on a rust-script buffer,
--- so only the dedicated script client publishes them. Called from the shared
--- LspAttach handler for the main rust_analyzer client.
--- @param client vim.lsp.Client
--- @param bufnr integer
function M.suppress_main_ra_diagnostics(client, bufnr)
    if not M.is_rust_script(bufnr) then
        return
    end
    local ns = vim.lsp.diagnostic.get_namespace(client.id)
    vim.diagnostic.enable(false, { ns_id = ns, bufnr = bufnr })
end

return M
