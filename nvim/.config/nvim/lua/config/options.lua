vim.g.mapleader = " "
vim.opt.swapfile = false

vim.api.nvim_create_autocmd("BufWinEnter", {
  callback = function()
    if vim.bo.buftype == "" and vim.fn.bufname() ~= "" then
      vim.opt_local.winbar = "%=%m %f"
    else
      vim.opt_local.winbar = ""
    end
  end,
})
