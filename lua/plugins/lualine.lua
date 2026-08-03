return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      table.insert(opts.sections.lualine_c, 1, {
        function()
          local pickers = require("snacks").picker.get({ source = "explorer" })
          local item = pickers[1] and pickers[1]:current()
          return item and vim.fn.fnamemodify(item.file, ":.") or ""
        end,
        cond = function()
          return vim.bo.filetype == "snacks_picker_list"
        end,
        icon = "󰉋",
      })
    end,
  },
}
