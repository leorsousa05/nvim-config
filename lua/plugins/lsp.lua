-- LSP, completion e instalador de servidores
return {
  -- Completion
  { "saghen/blink.cmp", version = "1.*", opts = {} },

  -- mason instala os servidores, lspconfig define como iniciar
  { "mason-org/mason.nvim", opts = {} },
  { "neovim/nvim-lspconfig", dependencies = { "saghen/blink.cmp" },
    config = function()
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      vim.lsp.config("lua_ls", { settings = { Lua = { diagnostics = { globals = { "vim" } } } } })
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local map = function(keys, fn, desc)
            vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
          end
          map("gd", vim.lsp.buf.definition, "Ir para definição")
          map("<leader>rn", vim.lsp.buf.rename, "Renomear")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>d", vim.diagnostic.open_float, "Diagnóstico da linha")
        end,
      })
    end,
  },
  { "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    opts = { ensure_installed = { "lua_ls", "pyright", "ts_ls", "bashls", "jsonls", "clangd" } },
  },

  -- Formatters e linters instalados pelo mason (usados pelo conform)
  { "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = { ensure_installed = { "stylua", "ruff", "prettier" } },
  },
}
