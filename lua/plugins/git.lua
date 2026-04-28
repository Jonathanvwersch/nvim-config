return {
  {
    "polarmutex/git-worktree.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      {
        "<leader>gw",
        function()
          local wt = require("git-worktree")
          local lines = vim.fn.systemlist("git worktree list")
          local items = {}
          for _, line in ipairs(lines) do
            local path, branch = line:match("^(%S+)%s+%S+%s+%[(.+)%]")
            if path and branch then
              table.insert(items, { path = path, branch = branch })
            end
          end
          vim.ui.select(items, {
            prompt = "Switch worktree:",
            format_item = function(item) return item.branch .. "  " .. item.path end,
          }, function(item)
            if item then wt.switch_worktree(item.path) end
          end)
        end,
        desc = "Git: Switch worktree",
      },
    },
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diff view (working tree)" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File history (current)" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "File history (repo)" },
    },
    opts = {
      enhanced_diff_hl = true,
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = true,
    },
  },

  {
    "johnseth97/gh-dash.nvim",
    cmd = { "GHdash", "GHdashToggle" },
    keys = {
      { "<leader>gp", "<cmd>GHdashToggle<cr>", desc = "GitHub PRs (gh-dash)" },
    },
    opts = {
      autoinstall = true,
    },
  },
}
