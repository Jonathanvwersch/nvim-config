local ai_terms = {
  claude = {
    name = "Claude Code",
    cmd = { "claude" },
    buf = nil,
    win = nil,
  },
  codex = {
    name = "Codex",
    cmd = { "codex" },
    buf = nil,
    win = nil,
  },
}

local function close_ai_terminal(term)
  if term.win and vim.api.nvim_win_is_valid(term.win) then
    vim.api.nvim_win_close(term.win, true)
  end
  term.win = nil
end

local function close_other_ai_terminals(current)
  for _, term in pairs(ai_terms) do
    if term ~= current then close_ai_terminal(term) end
  end
end

local function toggle_ai_terminal(term)
  if term.win and vim.api.nvim_win_is_valid(term.win) then
    close_ai_terminal(term)
    return
  end

  if vim.fn.executable(term.cmd[1]) ~= 1 then
    vim.notify(term.cmd[1] .. " CLI not found in PATH", vim.log.levels.ERROR, { title = "Neovim" })
    return
  end

  close_other_ai_terminals(term)

  vim.cmd("botright vsplit")
  local win = vim.api.nvim_get_current_win()
  local width = math.max(64, math.floor(vim.o.columns * 0.32))
  vim.api.nvim_win_set_width(win, width)

  if term.buf and vim.api.nvim_buf_is_valid(term.buf) then
    vim.api.nvim_win_set_buf(win, term.buf)
    term.win = win
    vim.cmd("startinsert")
    return
  end

  vim.cmd("enew")
  local buf = vim.api.nvim_get_current_buf()
  term.buf = buf
  term.win = win
  vim.bo[buf].bufhidden = "hide"
  vim.bo[buf].buflisted = false

  vim.fn.termopen(term.cmd)
  vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { buffer = buf, silent = true, desc = "Terminal normal mode" })
  vim.keymap.set("t", "<C-q>", function() close_ai_terminal(term) end, {
    buffer = buf,
    silent = true,
    desc = term.name .. ": Close pane",
  })
  vim.keymap.set("n", "q", function() close_ai_terminal(term) end, {
    buffer = buf,
    silent = true,
    desc = term.name .. ": Close pane",
  })
  vim.cmd("startinsert")
end

local function toggle_claude_code_terminal() toggle_ai_terminal(ai_terms.claude) end
local function toggle_codex_terminal() toggle_ai_terminal(ai_terms.codex) end

vim.keymap.set("n", "<leader>cc", toggle_claude_code_terminal, { desc = "Claude Code: Toggle Terminal" })
vim.keymap.set("n", "<leader>cx", toggle_codex_terminal, { desc = "Codex: Toggle Terminal" })

return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      panel = {
        enabled = false,
      },
      suggestion = {
        enabled = true,
        auto_trigger = false,
        hide_during_completion = true,
        debounce = 150,
        trigger_on_accept = false,
        keymap = {
          accept = "<Tab>",
          accept_word = false,
          accept_line = false,
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
          toggle_auto_trigger = false,
        },
      },
    },
    config = function(_, opts)
      require("copilot").setup(opts)

      -- Keep Copilot ghost text hidden while blink completion menu is open.
      vim.api.nvim_create_autocmd("User", {
        pattern = "BlinkCmpMenuOpen",
        callback = function()
          vim.b.copilot_suggestion_hidden = true
        end,
      })

      vim.api.nvim_create_autocmd("User", {
        pattern = "BlinkCmpMenuClose",
        callback = function()
          vim.b.copilot_suggestion_hidden = false
        end,
      })
    end,
  },
}
