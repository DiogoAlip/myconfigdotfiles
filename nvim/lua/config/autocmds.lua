-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spe")

-- Ruta donde se guardará el nombre del tema
local theme_cache = vim.fn.stdpath("config") .. "/.last_theme"

-- 1. Función para guardar el tema cuando lo cambies
vim.api.nvim_create_autocmd("ColorScheme", {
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

-- 2. Función para cargar el último tema guardado al iniciar
local function load_last_theme()
  local f = io.open(theme_cache, "r")
  if f then
    local theme = f:read("*all")
    f:close()

    theme = theme:gsub("%s+", "")

    if theme and theme ~= "" then
      -- Usamos pcall para evitar errores si el tema fue desinstalado
      pcall(vim.cmd.colorscheme, theme)
    end
  end
end

-- Ejecutamos la carga al final del inicio
vim.api.nvim_create_autocmd("User", {
  pattern = "LazyVimStarted",
  callback = function()
    load_last_theme()
  end,
})
