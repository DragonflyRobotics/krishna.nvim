return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
        style = "storm",
        transparent = true,
        styles = {
           comments = { italic = true },
           keywords = { italic = true },
           sidebars = "transparent",
           floats = "transparent",
        },
    },
  },
}
