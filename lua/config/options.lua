-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
vim.g.snacks_animate = false

local opt = vim.opt

opt.relativenumber = true -- relative line numbers (easier for j/k jumps)
opt.scrolloff = 8 -- keep cursor away from edges
opt.wrap = true
opt.breakindent = true -- wrapped lines respect indent level
opt.linebreak = true
opt.conceallevel = 3 -- hide all markdown markup
opt.concealcursor = "nc" -- hide markup in normal/command mode
opt.updatetime = 200 -- faster diagnostics
opt.foldlevel = 99 -- don't auto-fold tables
opt.smoothscroll = false -- smoother visuals cost responsiveness on large buffers
opt.cmdheight = 0 -- hide command line when not in use
opt.fillchars = { vert = " ", horiz = " ", verthoriz = " ", horizup = " ", horizdown = " ", vertleft = " ", vertright = " " }

-- Enforce a known-good UTF-8 locale in Neovim under tmux/macOS.
local utf8_locale = "en_US.UTF-8"
vim.env.LANG = utf8_locale
vim.env.LC_ALL = utf8_locale
vim.env.LC_CTYPE = utf8_locale

-- Let tmux own the top edge when Neovim is running inside it.
if vim.env.TMUX and vim.env.TMUX ~= "" then
  opt.showtabline = 0
end

-- Ensure Mason-installed binaries (including tree-sitter) are available in Neovim sessions.
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if vim.fn.isdirectory(mason_bin) == 1 then
  local path = vim.env.PATH or ""
  if not string.find(":" .. path .. ":", ":" .. mason_bin .. ":", 1, true) then
    vim.env.PATH = mason_bin .. ":" .. path
  end
end
