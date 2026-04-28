local function reload_modules(modules)
  for _, module in ipairs(modules) do
    package.loaded[module] = nil
    local ok, err = pcall(require, module)
    if not ok then
      vim.notify(("Failed reloading %s: %s"):format(module, err), vim.log.levels.ERROR)
      return false
    end
  end
  return true
end

local function reload_nvim_config(sync_plugins)
  -- lazy.nvim does not support re-sourcing init.lua. Reload only runtime-safe modules.
  local ok = reload_modules({
    "config.options",
    "config.autocmds",
    "config.keymaps",
  })
  if not ok then
    return
  end

  if sync_plugins then
    local lazy_ok = pcall(vim.cmd, "Lazy sync")
    if not lazy_ok then
      vim.notify("Lazy sync is not available yet", vim.log.levels.WARN)
    end
  end

  local message = sync_plugins and "Reloaded config modules (+ Lazy sync)" or "Reloaded config modules"
  vim.notify(message, vim.log.levels.INFO)
end

vim.api.nvim_create_user_command("ReloadNvim", function(opts)
  reload_nvim_config(opts.bang)
end, {
  bang = true,
  desc = "Reload Neovim config (! also runs :Lazy sync)",
})
