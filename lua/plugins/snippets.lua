---@type LazySpec
return {
  {
    "L3MON4D3/LuaSnip",
    config = function(plugin, opts)
      local luasnip = require "luasnip"

      vim.keymap.set(
        "i",
        "<Tab>",
        function() return luasnip.expand_or_jumpable() and "<Plug>luasnip-expand-or-jump" or "<Tab>" end,
        { expr = true, silent = true }
      )
      vim.keymap.set({ "s" }, "<Tab>", function() luasnip.jump(1) end, { silent = true })
      vim.keymap.set({ "i", "s" }, "<S-Tab>", function() luasnip.jump(-1) end, { silent = true })

      vim.keymap.set({ "i", "s" }, "<C-E>", function()
        if luasnip.choice_active() then luasnip.change_choice(1) end
      end, { silent = true })

      require("luasnip.loaders.from_snipmate").lazy_load { paths = "~/.config/nvim/snippets" }
      -- include the default astronvim config that calls the setup call
      require "astronvim.plugins.configs.luasnip"(plugin, opts)
    end,
  },
}
