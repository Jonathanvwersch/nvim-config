-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- Quick save
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>W", "<cmd>wa<cr>", { desc = "Save all files" })

vim.api.nvim_create_user_command("W", "write", {})

-- Save with Cmd+S too (for GUI clients that pass the Cmd modifier)
map({ "i", "x", "n", "s" }, "<D-s>", "<cmd>w<cr><esc>", { desc = "Save File" })
map("n", "<leader>uR", "<cmd>ReloadNvim<cr>", { desc = "Reload Neovim config" })
-- Center screen after half-page jumps and search navigation
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Copy file paths to clipboard
map("n", "<leader>cp", ":let @+ = expand('%:p')<CR>", { desc = "Copy absolute path" })
map("n", "<leader>cr", ":let @+ = expand('%')<CR>", { desc = "Copy relative path" })

-- :CopyBuffer copies relative path, :CopyBuffer! copies absolute path
vim.api.nvim_create_user_command("CopyBuffer", function(opts)
  local path = opts.bang and vim.fn.expand("%:p") or vim.fn.expand("%:.")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { bang = true })

-- Stay in visual mode after indent
map("v", "<", "<gv")
map("v", ">", ">gv")
