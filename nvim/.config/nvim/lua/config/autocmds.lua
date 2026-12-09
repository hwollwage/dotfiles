local function set_snacks_highlights()
  local highlights = {
    SnacksPickerGitStatusModified = { fg = "#e5c07b" },
    SnacksPickerGitStatusUntracked = { fg = "#a8d687" },
    SnacksPickerGitStatusAdded = { fg = "#61afef" },
    SnacksPickerGitStatusDeleted = { fg = "#e06c75" },
    SnacksPickerGitStatusRenamed = { fg = "#c678dd" },
    SnacksPickerGitStatusCopied = { fg = "#56b6c2" },
    SnacksPickerGitStatusUnmerged = { fg = "#be5046" },
    SnacksPickerGitStatusIgnored = { fg = "#5c6370" },
    SnacksPickerGitStatusStaged = { fg = "#98c379" },
    SnacksPickerFile = { fg = "#FFFFFF" },
    SnacksPickerPathHidden = { fg = "#FFFFFF" },
  }

  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

set_snacks_highlights()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_snacks_highlights })

-- dragndrop
local orig_paste = vim.paste
rawset(vim, "paste", function(lines, phase)
  if vim.fn.mode() == "n" and #lines == 1 then
    local path = vim.trim(lines[1]):gsub("^['\"](.*)['\"]$", "%1")
    local src_path = path:gsub("\\ ", " ")

    if vim.fn.filereadable(src_path) == 1 then
      local target_dir = vim.fn.getcwd()

      if Snacks and Snacks.picker then
        local ok, pickers = pcall(Snacks.picker.get, { source = "explorer" })
        if ok and type(pickers) == "table" then
          local _, explorer = next(pickers)
          if explorer and type(explorer.current) == "function" then
            local item = explorer:current()
            if item and item.file then
              target_dir = vim.fn.isdirectory(item.file) == 1 and item.file or vim.fn.fnamemodify(item.file, ":h")
            end
          end
        end
      end

      local filename = vim.fn.fnamemodify(src_path, ":t")
      local dest_path = target_dir .. "/" .. filename

      if vim.fn.fnamemodify(src_path, ":p") ~= vim.fn.fnamemodify(dest_path, ":p") then
        local ok, err = vim.uv.fs_copyfile(src_path, dest_path)
        if not ok then
          vim.notify("failed to copy file: " .. tostring(err), vim.log.levels.ERROR)
          return true
        end
        local rel_dir = vim.fn.fnamemodify(target_dir, ":.")
        vim.notify("file copied to: " .. rel_dir .. "/" .. filename, vim.log.levels.INFO)
      end

      vim.cmd("edit " .. vim.fn.fnameescape(dest_path))
      if Snacks and Snacks.explorer then
        pcall(Snacks.explorer.reveal)
      end
      return true
    end
  end

  return orig_paste(lines, phase)
end)

-- reset & re-render buff img
local img_patterns = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.bmp", "*.ico" }

vim.api.nvim_create_autocmd("BufLeave", {
  pattern = img_patterns,
  callback = function(ev)
    if Snacks and Snacks.image and Snacks.image.placement then
      pcall(Snacks.image.placement.clean, ev.buf)
    end
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  pattern = img_patterns,
  callback = function(ev)
    if Snacks and Snacks.image then
      vim.defer_fn(function()
        if vim.api.nvim_buf_is_valid(ev.buf) and vim.api.nvim_get_current_buf() == ev.buf then
          vim.b[ev.buf].snacks_image_attached = nil
          pcall(Snacks.image.buf.attach, ev.buf)
        end
      end, 80)
    end
  end,
})

-- conceallevel md
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text", "gitcommit" },
  callback = function()
    vim.schedule(function()
      vim.opt_local.conceallevel = 0
      vim.opt_local.concealcursor = ""
      vim.opt_local.spell = false
    end)
  end,
})
