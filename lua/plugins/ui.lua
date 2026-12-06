-- Aparência: tema, statusline e ícones
return {
  { "catppuccin/nvim", name = "catppuccin", priority = 1000,
    config = function()
      require("catppuccin").setup({
        integrations = {
          snacks = { enabled = true }, telescope = true, neotree = true, which_key = true,
          blink_cmp = true, gitsigns = true, bufferline = true, noice = true, flash = true,
          treesitter = true, native_lsp = { enabled = true }, mason = true,
        },
      })
      vim.cmd.colorscheme("catppuccin-mocha")
    end,
  },
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { options = { theme = "catppuccin" } },
  },
  -- Mostra atalhos disponíveis depois de apertar <leader>
  { "folke/which-key.nvim", event = "VeryLazy", opts = {} },

  -- Utilitários: notificações, arquivo grande, destaque de palavra sob o cursor.
  -- Dashboard/picker/indent do snacks ficam desligados: já temos mini.starter, telescope e ibl
  { "folke/snacks.nvim", priority = 1000, lazy = false,
    opts = {
      bigfile = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      words = { enabled = true },
    },
  },

  -- Abas de buffers no topo
  { "akinsho/bufferline.nvim", version = "*", event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<Tab>", "<cmd>BufferLineCycleNext<cr>", desc = "Próximo buffer" },
      { "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", desc = "Buffer anterior" },
      { "<leader>bd", "<cmd>bdelete<cr>", desc = "Fechar buffer" },
    },
    opts = { options = { diagnostics = "nvim_lsp", always_show_bufferline = false } },
  },

  -- Cmdline, mensagens e popups bonitos (sobre o snacks.notifier)
  { "folke/noice.nvim", event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = { presets = { bottom_search = true, command_palette = true, long_message_to_split = true } },
  },

  -- Linhas guia de indentação
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", event = "BufReadPost",
    opts = { indent = { char = "│" }, scope = { enabled = true } },
  },
}
