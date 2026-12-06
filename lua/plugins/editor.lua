-- Navegação, busca, git e edição
return {
  -- Fuzzy finder
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar arquivo" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Buscar no texto" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Ajuda" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Arquivos recentes" },
      { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnósticos" },
    },
    config = function()
      require("telescope").setup({})
      pcall(require("telescope").load_extension, "fzf")
    end,
  },
  -- Fuzzy matcher em C pro telescope (rápido em projetos grandes)
  { "nvim-telescope/telescope-fzf-native.nvim", build = "make", lazy = true },

  -- File explorer lateral
  { "nvim-neo-tree/neo-tree.nvim", branch = "v3.x", cmd = "Neotree",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
    keys = { { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Explorer" } },
    opts = { filesystem = { follow_current_file = { enabled = true } } },
  },

  -- Git: sinais na coluna ao lado dos números
  { "lewis6991/gitsigns.nvim", opts = {} },

  -- Formatação: formatters externos (instalados pelo mason), LSP como fallback
  { "stevearc/conform.nvim", cmd = "ConformInfo",
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true, lsp_format = "fallback" }) end, desc = "Formatar" },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format" },
        javascript = { "prettier" }, typescript = { "prettier" },
        json = { "prettier" }, html = { "prettier" }, css = { "prettier" }, markdown = { "prettier" },
      },
      format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
    },
  },

  -- Fecha parênteses/aspas automaticamente
  { "echasnovski/mini.pairs", event = "InsertEnter", opts = {} },

  -- Surround: sa (adiciona), sd (apaga), sr (troca). Ex: saiw" põe aspas na palavra
  { "echasnovski/mini.surround", event = "VeryLazy", opts = {} },

  -- Destaca TODO/FIXME/NOTE e lista tudo no telescope (<leader>ft)
  { "folke/todo-comments.nvim", dependencies = { "nvim-lua/plenary.nvim" },
    event = "VeryLazy", opts = {},
    keys = { { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "TODOs" } },
  },

  -- Lista de erros/referências em painel
  { "folke/trouble.nvim", cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnósticos (projeto)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Diagnósticos (arquivo)" },
      { "<leader>xr", "<cmd>Trouble lsp toggle<cr>", desc = "Referências LSP" },
    },
    opts = {},
  },

  -- Busca e substitui no projeto com preview
  { "MagicDuck/grug-far.nvim", cmd = "GrugFar", opts = {},
    keys = { { "<leader>fR", "<cmd>GrugFar<cr>", desc = "Buscar e substituir" } },
  },

  -- Diff e histórico do git em painel
  { "sindrets/diffview.nvim", cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diff do git" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Histórico do arquivo" },
    },
    opts = {},
  },
}
