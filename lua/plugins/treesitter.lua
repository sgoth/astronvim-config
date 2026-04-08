return {
  -- Customize Treesitter
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    treesitter = {
      ensure_installed = {
        "lua",
        "vim",
        "git_config",
        "git_rebase",
        "gitattributes",
        "gitcommit",
        "gitignore",
        "python",
        "bash",
        "cmake",
        "diff",
      },
    },
  },
}
