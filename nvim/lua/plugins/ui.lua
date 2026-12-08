return {
  {
    "L3MON4D3/LuaSnip",
    keys = function()
      return {}
    end,
    config = function()
      -- Carga snippets estilo VSCode desde tu carpeta personalizada
      require("luasnip.loaders.from_vscode").lazy_load({ paths = { "./lua/snippets" } })
    end,
  },
}
