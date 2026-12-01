-- Add or configure language servers here.
-- Both mason-lspconfig (auto-install) and vim.lsp (config + enable) read this table.
local servers = {
  pyright = {},
  lua_ls = {},
  gopls = {
    settings = {
      gopls = {
        gofumpt = true,
        analyses = { unusedparams = true },
        staticcheck = true,
      },
    },
  },
  rust_analyzer = {},
  ts_ls = {},
}

return {
  {
    "williamboman/mason.nvim",
    lazy = false,
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = vim.tbl_keys(servers),
    },
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local cmp_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      if cmp_ok then
        capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
      end

      vim.lsp.config("*", { capabilities = capabilities })
      for server, server_opts in pairs(servers) do
        vim.lsp.config(server, server_opts)
      end
      vim.lsp.enable(vim.tbl_keys(servers))

      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = {
          focusable = false,
          style = "minimal",
          border = "rounded",
          source = "always",
          header = "",
          prefix = "",
        },
      })

      local lsp_group = vim.api.nvim_create_augroup("nazri_lsp_attach", { clear = true })
      vim.api.nvim_create_autocmd("LspAttach", {
        group = lsp_group,
        callback = function(event)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
          end

          map("n", "K", vim.lsp.buf.hover, "LSP hover")
          map("n", "gd", vim.lsp.buf.definition, "LSP definition")
          map("n", "gr", vim.lsp.buf.references, "LSP references")
          map("n", "<leader>ca", vim.lsp.buf.code_action, "LSP code action")
          map("n", "<leader>rn", vim.lsp.buf.rename, "LSP rename")
          map("n", "<leader>D", vim.lsp.buf.type_definition, "LSP type definition")
          map("i", "<C-k>", vim.lsp.buf.signature_help, "LSP signature help")
          map("n", "<leader>e", vim.diagnostic.open_float, "Show diagnostic error")
          map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, "Previous diagnostic")
          map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
        end,
      })
    end,
  },
}
