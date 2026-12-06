-- Movimento pelo código e entre arquivos
return {
  -- Pula pra qualquer posição da tela digitando 2 letras (<leader>j)
  -- Não usa "s" porque mini.surround já usa "s" como prefixo
  { "folke/flash.nvim", event = "VeryLazy", opts = {},
    keys = {
      { "<leader>j", function() require("flash").jump() end, mode = { "n", "x", "o" }, desc = "Pular para" },
      { "<leader>J", function() require("flash").treesitter() end, mode = { "n", "x", "o" }, desc = "Pular (treesitter)" },
    },
  },

  -- Marca arquivos importantes e troca entre eles rápido
  { "ThePrimeagen/harpoon", branch = "harpoon2", dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>a", function() require("harpoon"):list():add() end, desc = "Marcar arquivo (harpoon)" },
      { "<leader>h", function() local h = require("harpoon") local l = h:list() h.ui:toggle_quick_menu(l) end, desc = "Menu harpoon" },
      { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon 1" },
      { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon 2" },
      { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon 3" },
      { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon 4" },
    },
    config = function()
      require("harpoon"):setup()
    end,
  },
}
