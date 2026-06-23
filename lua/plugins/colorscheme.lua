return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "night",
      transparent = true,
      terminal_colors = true,
    },
  },

  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 900,
    opts = {
      contrast = "hard",
      transparent_mode = true,
    },
  },

  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 800,
    opts = {
      variant = "main",
      dark_variant = "main",
      disable_background = true,
      disable_float_background = true,
    },
  },
  {
    "nyoom-engineering/oxocarbon.nvim",
  },
  {
    "alligator/accent.vim", 
  }
}
