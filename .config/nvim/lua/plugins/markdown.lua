return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = "markdown",
  keys = {
    { "<leader>mr", "<cmd>RenderMarkdown toggle<cr>", desc = "[M]arkdown [R]ender toggle" },
  },
  opts = {
    anti_conceal = { enabled = false },
  },
}
