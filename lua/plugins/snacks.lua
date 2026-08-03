return {
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>sg",
        function()
          Snacks.picker.grep({ cwd = LazyVim.root.git() })
        end,
        desc = "Grep (Git Root)",
      },
    },
    opts = function(_, opts)
      opts.dashboard = vim.tbl_deep_extend("force", opts.dashboard or {}, {
        enabled = false,
        preset = {
          header = [[
██╗  ██╗███████╗██╗     ██╗      ██████╗
██║  ██║██╔════╝██║     ██║     ██╔═══██╗
███████║█████╗  ██║     ██║     ██║   ██║
██╔══██║██╔══╝  ██║     ██║     ██║   ██║
██║  ██║███████╗███████╗███████╗╚██████╔╝
╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝ ╚═════╝

     ██╗ ██████╗ ███╗   ██╗ █████╗ ████████╗██╗  ██╗ █████╗ ███╗   ██╗
     ██║██╔═══██╗████╗  ██║██╔══██╗╚══██╔══╝██║  ██║██╔══██╗████╗  ██║
     ██║██║   ██║██╔██╗ ██║███████║   ██║   ███████║███████║██╔██╗ ██║
██   ██║██║   ██║██║╚██╗██║██╔══██║   ██║   ██╔══██║██╔══██║██║╚██╗██║
╚█████╔╝╚██████╔╝██║ ╚████║██║  ██║   ██║   ██║  ██║██║  ██║██║ ╚████║
 ╚════╝  ╚═════╝ ╚═╝  ╚═══╝╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝]],
        },
      })

      opts.input = vim.tbl_deep_extend("force", opts.input or {}, {
        enabled = false,
      })

      opts.scroll = vim.tbl_deep_extend("force", opts.scroll or {}, {
        enabled = false,
      })

      opts.indent = vim.tbl_deep_extend("force", opts.indent or {}, {
        enabled = false,
      })

      opts.scope = vim.tbl_deep_extend("force", opts.scope or {}, {
        enabled = false,
      })

      opts.words = vim.tbl_deep_extend("force", opts.words or {}, {
        enabled = false,
      })

      opts.picker = vim.tbl_deep_extend("force", opts.picker or {}, {
        ui_select = false,
        -- Disable grep preview to prevent LSP from attaching to preview
        -- scratch buffers, which causes buf_attach_client crashes on fast
        -- picker navigation/selection in large TypeScript projects.
        sources = {
          grep = {
            preview = false,
          },
          explorer = {
            title = "",
            layout = {
              auto_hide = { "input" },
            },
          },
        },
      })

      -- Keep image rendering disabled in tmux; force avoids hard health errors
      -- for kitty-graphics detection while preserving optional usage.
      opts.image = vim.tbl_deep_extend("force", opts.image or {}, {
        enabled = false,
        force = true,
      })

      opts.notifier = vim.tbl_deep_extend("force", opts.notifier or {}, {
        enabled = false,
      })

      local ok, snacks = pcall(require, "snacks")
      if ok and snacks.notifier and snacks.notifier.meta then
        snacks.notifier.meta.health = false
      end
    end,
  },
}
