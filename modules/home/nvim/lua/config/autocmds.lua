-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local function externo(patrones, abrir)
  vim.api.nvim_create_autocmd("BufReadCmd", {
    pattern = patrones,
    callback = function(ev)
      abrir(vim.fn.fnamemodify(ev.file, ":p"))
      vim.schedule(function()
        Snacks.bufdelete(ev.buf)
      end)
    end,
  })
end

externo({ "*.mp3", "*.wav", "*.flac", "*.mp4", "*.mkv", "*.mov", "*.gif" }, function(f)
  vim.system({ "mpv", "--force-window", "--loop-file=inf", f }, { detach = true })
end)

externo({ "*.pdf", "*.epub", "*.djvu" }, function(f)
  vim.ui.open(f)
end)
