-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.opt.clipboard = "unnamedplus"
vim.api.nvim_create_autocmd("SessionLoadPost", {
  desc = "Eliminar búferes vacíos y sin nombre tras cargar una sesión",
  callback = function()
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      -- Comprueba si el búfer está cargado, no tiene nombre, es de tipo normal y no ha sido modificado
      if
        vim.api.nvim_buf_is_loaded(bufnr)
        and vim.api.nvim_buf_get_name(bufnr) == ""
        and vim.bo[bufnr].buftype == ""
        and not vim.bo[bufnr].modified
      then
        vim.api.nvim_buf_delete(bufnr, {})
      end
    end
  end,
})
