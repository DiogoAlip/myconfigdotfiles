return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function(_, opts)
    if opts.sections and opts.sections.lualine_y then
      opts.sections.lualine_y = vim.tbl_filter(function(component)
        return component ~= "progress"
      end, opts.sections.lualine_y)
    end
  end,
}
