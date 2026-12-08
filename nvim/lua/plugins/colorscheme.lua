return {
  {
    "rebelot/kanagawa.nvim",
    opts = {
      -- transparent = false,
      -- transparent_background = true,
      float = {
        -- transparent = true,
      },
    },
  },

  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      lazy = false,
      -- transparent_background = true,
      float = {
        -- transparent = true,
      },
    },
  },

  {
    "rose-pine/neovim",
    name = "rose-pine",
    opts = {
      variant = "auto",
      dark_variant = "main",
      styles = {
        italic = true,
        -- transparency = true,
      },
    },
  },

  {
    "folke/tokyonight.nvim",
    lazy = false,
    opts = {
      -- transparent = true,
      styles = {
        -- sidebars = "transparent",
        -- floats = "transparent",
      },
    },
    {
      "Gentleman-Programming/gentleman-kanagawa-blur",
      name = "gentleman-kanagawa-blur",
      priority = 1000,
    },
  },
}
