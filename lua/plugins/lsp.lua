-- LSP configuration for trial-os stack
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- Tailwind
        "tailwindcss-language-server",
        -- JSON / YAML (schema validation for package.json, turbo.json etc.)
        "json-lsp",
        "yaml-language-server",
        -- SQL (drizzle migrations)
        "sqlls",
        -- Lua (editing this nvim config)
        "lua-language-server",
        "stylua",
        -- Treesitter parser compiler
        "tree-sitter-cli",
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          -- vtsls's default root_dir anchors to pnpm-lock.yaml (monorepo root).
          -- The root tsconfig has include:[] so definitions fail for www/ files.
          -- Override to use nearest tsconfig.json instead, giving each package
          -- its own vtsls instance with the correct paths config.
          root_dir = function(bufnr, on_dir)
            local root = vim.fs.root(bufnr, "tsconfig.json")
            on_dir(root or vim.fn.getcwd())
          end,
          -- Don't start vtsls for files outside any tsconfig scope
          single_file_support = false,
          settings = {
            vtsls = {
              autoUseWorkspaceTsdk = false,
              -- Avoid scanning node_modules for typings eagerly
              tsdk = vim.fn.getcwd() .. "/node_modules/typescript/lib",
            },
            typescript = {
              -- Defer heavy operations so buffer open doesn't block the UI
              tsserver = {
                maxTsServerMemory = 4096,
              },
            },
          },
        },
        -- Tailwind: recognise Tailwind in all the places we use it.
        tailwindcss = {
          filetypes = {
            "html", "css",
            "javascript", "javascriptreact",
            "typescript", "typescriptreact",
          },
          root_dir = function(bufnr, on_dir)
            local name = vim.api.nvim_buf_get_name(bufnr)
            if name == "" or not name:match("/www/") then
              return
            end

            local root = vim.fs.root(name, {
              "tailwind.config.ts",
              "tailwind.config.js",
              "postcss.config.js",
              "postcss.config.cjs",
              "package.json",
            })

            if root then
              on_dir(root)
            end
          end,
          settings = {
            tailwindCSS = {
              experimental = {
                -- Pick up className strings from clsx / cn helpers
                classRegex = {
                  { "cn\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
                  { "clsx\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
                  { "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
                },
              },
            },
          },
        },
        -- YAML: attach schemas for common config files in the monorepo
        yamlls = {
          settings = {
            yaml = {
              schemas = {
                ["https://json.schemastore.org/github-workflow.json"] = ".github/workflows/*.yml",
                ["https://json.schemastore.org/turbo.json"] = "turbo.json",
              },
            },
          },
        },
      },
    },
  },
}
