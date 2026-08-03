-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- In the Snacks explorer, l opens a file/toggles a dir without stealing focus.
-- We use FileType + vim.schedule so our keymap is set after snacks' own map() call.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "snacks_picker_list",
  callback = function(args)
    local buf = args.buf
    vim.schedule(function()
      -- Only apply to the explorer source, not other pickers (files, grep, etc.)
      local pickers = require("snacks").picker.get({ source = "explorer" })
      if not (pickers and pickers[1]) then
        return
      end
      vim.keymap.set("n", "l", function()
        local explorer_pickers = require("snacks").picker.get({ source = "explorer" })
        local picker = explorer_pickers and explorer_pickers[1]
        if not picker then
          return
        end
        -- Use the picker's action system so the action object is properly constructed
        picker:action("confirm")
        -- Return focus to the list; no-op for dirs since confirm doesn't move focus for them
        picker:focus("list")
      end, { buffer = buf, nowait = true, noremap = true, silent = true })
    end)
  end,
})


-- Auto-save when leaving insert mode or changing text in normal mode.
vim.api.nvim_create_autocmd({ "InsertLeavePre", "TextChanged", "TextChangedI" }, {
  callback = function()
    if vim.bo.modifiable and not vim.bo.readonly then
      vim.cmd("silent! update")
    end
  end,
})

-- Hide tmux chrome when nvim starts, restore when it exits.
-- Run immediately on load — VimEnter has already fired by the time VeryLazy
-- loads this file, so we can't use it. FocusGained covers re-entry after
-- switching tmux windows and back.
if os.getenv("TMUX") then
  vim.fn.system("tmux set -g status off; tmux setw pane-border-status off")

  vim.api.nvim_create_autocmd("FocusGained", {
    callback = function()
      vim.fn.system("tmux set -g status off; tmux setw pane-border-status off")
    end,
  })
  vim.api.nvim_create_autocmd("VimLeave", {
    callback = function()
      vim.fn.system("tmux set -g status on; tmux setw pane-border-status top")
    end,
  })
end
