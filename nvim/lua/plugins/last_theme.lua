local theme_cache = vim.fn.stdpath("config") .. "/.last_theme"

-- 1. Mantenemos el Autocmd para guardar el tema cuando lo cambies
local theme_group = vim.api.nvim_create_augroup("ThemeSaver", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
  group = theme_group,
  callback = function()
    local theme = vim.g.colors_name
    if theme then
      local f = io.open(theme_cache, "w")
      if f then
        f:write(theme)
        f:close()
      end
    end
  end,
})

-- 2. Le decimos a LazyVim que use nuestra lógica para decidir qué tema cargar
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        -- Leemos el caché
        local f = io.open(theme_cache, "r")
        if f then
          local theme = f:read("*all"):gsub("%s+", "")
          f:close()

          if theme and theme ~= "" then
            -- Intentamos cargar el tema guardado
            local ok = pcall(vim.cmd.colorscheme, theme)
            if ok then
              return -- Si funcionó, terminamos aquí
            end
          end
        end

        -- Fallback: Si no hay archivo o el tema fue desinstalado, cargamos uno por defecto
        vim.cmd.colorscheme("tokyonight-moon")
      end,
    },
  },
}
