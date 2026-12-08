return {
  "stevearc/oil.nvim",
  opts = {
    float = {
      padding = 2,
      max_width = 70,
      max_height = 30,
      border = "rounded",
    },
    view_options = {
        show_hidden = true,
    },
  },
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    {
      "<leader>p",
      function()
        require("oil").toggle_float()
      end,
      desc = "Open Oil Floating Window",
    },
    {
      "q",
      function()
        require("oil").close()
      end,
      desc = "Close Oil Floating Window",
    },
  },
}
