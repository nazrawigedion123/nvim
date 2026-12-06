local augroup = vim.api.nvim_create_augroup("nazri_core", { clear = true })

local transparent_groups = { "Normal", "NormalFloat", "FloatBorder", "Pmenu" }

local function apply_transparency()
  for _, group in ipairs(transparent_groups) do
    vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE" })
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = apply_transparency,
  desc = "Keep background transparent across colorscheme changes",
})

-- Apply immediately in case colorscheme was already set
apply_transparency()

local function apply_lsp_code_actions(bufnr, client, kinds)
  -- make_range_params() takes a window id, not a buffer number. BufWritePre
  -- may run for a buffer that is not shown in the current (or any valid) window.
  -- Source actions operate on the document, so send a whole-document range.
  local line_count = vim.api.nvim_buf_line_count(bufnr)
  local params = {
    textDocument = vim.lsp.util.make_text_document_params(bufnr),
    range = {
      start = { line = 0, character = 0 },
      ['end'] = { line = line_count, character = 0 },
    },
  }
  params.context = { only = kinds }

  local ok, results = pcall(vim.lsp.buf_request_sync, bufnr, "textDocument/codeAction", params, 3000)
  if not ok then
    return
  end

  for _, res in pairs(results or {}) do
    for _, r in pairs(res.result or {}) do
      if r.edit then
        vim.lsp.util.apply_workspace_edit(r.edit, client.offset_encoding)
      elseif r.command then
        vim.lsp.buf.execute_command(r.command)
      end
    end
  end
end

local format_on_save = {
  {
    pattern = "*.go",
    client = "gopls",
    code_actions = { "source.addMissingImports", "source.organizeImports", "source.fixAll" },
    desc = "Organize imports and format Go files on save",
  },
  {
    pattern = "*.rs",
    client = "rust_analyzer",
    desc = "Format Rust files on save",
  },
}

for _, rule in ipairs(format_on_save) do
  vim.api.nvim_create_autocmd("BufWritePre", {
    group = augroup,
    pattern = rule.pattern,
    desc = rule.desc,
    callback = function(args)
      local clients = vim.lsp.get_clients({ bufnr = args.buf, name = rule.client })
      if #clients == 0 then
        return
      end

      if rule.code_actions then
        apply_lsp_code_actions(args.buf, clients[1], rule.code_actions)
      end

      vim.lsp.buf.format({ bufnr = args.buf, name = rule.client, async = false })
    end,
  })
end
