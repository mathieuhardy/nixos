if vim.fn.has("autocmd") then
  local GeneralGroup = vim.api.nvim_create_augroup("General settings", { clear = true })

  -- Strip white spaces
  vim.api.nvim_create_autocmd({ "BufWrite" }, {
    pattern = global_opts.strip_whitespaces,
    callback = function()
      vim.cmd("StripWhitespace")
    end,
  })

  -- Set executable
  vim.api.nvim_create_autocmd({ "BufWritePost" }, {
    pattern = { "*" },
    callback = function()
      if starts_with(vim.fn.getline(1), "#!") then
        vim.cmd("silent !chmod a+x <afile>")
      end
    end,
  })

  -- Tab sizes according to filetypes
  for filetype, size in pairs(global_opts.tab_sizes) do
    autocmd_add_tab_size(GeneralGroup, filetype, size)
  end

  -- Autoformat
  vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = global_opts.auto_format,
    callback = function(args)
      require("conform").format({ bufnr = args.buf })
    end,
  })

  -- Templates
  local base_path = vim.fn.stdpath("config") .. "/templates"
  local paths = vim.fn.split(vim.fn.globpath(base_path, "skeleton.*"))

  for _, path in ipairs(paths) do
    local extension = path:gsub(base_path .. "/skeleton.", "")

    vim.api.nvim_create_autocmd({ "BufNewFile" }, {
      pattern = "*." .. extension,
      callback = function()
        load_template(extension)
      end,
    })
  end

  -- Disable conceallevel for filetypes
  vim.api.nvim_create_autocmd("FileType", {
    pattern = { "json", "jsonc", "typst" },
    callback = function()
      vim.opt_local.conceallevel = 0
    end,
  })

  -- Unload buffers when hidden
  vim.api.nvim_create_autocmd("BufWinLeave", {
    callback = function(args)
      local buf = args.buf

      vim.schedule(function()
        if not vim.api.nvim_buf_is_valid(buf) then return end
        if vim.fn.bufwinnr(buf) ~= -1 then return end
        if vim.bo[buf].buftype ~= "" then return end

        -- Don't delete if no other normal window remains (would close sidebars or quit)
        local has_other_normal_win = false
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          local wbuf = vim.api.nvim_win_get_buf(win)
          if wbuf ~= buf and vim.bo[wbuf].buftype == "" then
            has_other_normal_win = true
            break
          end
        end

        if has_other_normal_win then
          require("close_buffers").delete({ type = buf })
        end
      end)
    end,
  })
end
