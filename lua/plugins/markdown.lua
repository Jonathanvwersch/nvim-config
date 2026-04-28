return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    enabled = false,
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
    ---@module 'render-markdown'
    ---@type render_markdown.Config
    opts = {
      file_types = { "markdown" },
      max_file_size = 10.0,
      max_line_len = 10000,
      enabled = true,
      render_modes = { "n", "c", "i", "v" },
      anti_conceal = { enabled = false },
      heading = {
        enabled = true,
        sign = true,
        icons = { "󰲡 ", "󰲣 ", "󰲣 ", "󰲧 ", "󰲩 ", "󰲫 " },
      },
      code = {
        enabled = true,
        sign = true,
        style = "full",
        right_pad = 1,
      },
      pipe_table = {
        enabled = true,
        preset = "round",
        style = "full",
        cell = "overlay",
        padding = 1,
        min_width = 0,
        alignment_indicator = "━",
        border = {
          "┌", "┬", "┐",
          "├", "┼", "┤",
          "└", "┴", "┘",
          "│", "─",
        },
      },
      latex = { enabled = false },
    },
    ft = { "markdown" },
  },
  -- Add Markdown Preview plugin
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && pnpm install",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
      -- Force it to use a specific browser if needed, but usually it auto-detects
      -- Let's also ensure it's not trying to use a weird port
      vim.g.mkdp_port = '8888'
      vim.g.mkdp_auto_start = 0 -- opening a browser on every markdown buffer adds avoidable overhead
    end,
    ft = { "markdown" },
  },
}
