-- Formatting. <leader>f and format-on-save both dispatch per filetype:
--   js/ts/jsx/tsx, css, html, json, yaml, markdown -> prettier (only in repos with a prettier config)
--   go            -> goimports (organize imports) + gofumpt
--   templ         -> templ fmt
--   anything else -> whatever LSP attached can format (lua_ls, ...)
-- "never": otherwise ts_ls/jsonls would format instead when prettier is skipped
local prettier = { "prettier", lsp_format = "never" }

return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>f",
      function()
        require("conform").format({ async = true })
      end,
      desc = "[F]ormat buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      javascript = prettier,
      javascriptreact = prettier,
      typescript = prettier,
      typescriptreact = prettier,
      css = prettier,
      scss = prettier,
      html = prettier,
      json = prettier,
      jsonc = prettier,
      yaml = prettier,
      markdown = prettier,
      go = { "goimports", "gofumpt" },
      templ = { "templ" },
    },
    formatters = {
      -- skip repos without a prettier config, so saves don't reformat untouched code
      prettier = { require_cwd = true },
    },
    default_format_opts = {
      lsp_format = "fallback",
    },
    format_on_save = {
      timeout_ms = 1000,
    },
  },
}
