-- Tela inicial ao abrir só "nvim" (sem arquivo), feita com snacks.dashboard
-- Merge com a spec do snacks em ui.lua (opts são mesclados pelo lazy)
return {
  { "folke/snacks.nvim",
    opts = {
      dashboard = {
        enabled = true,
        preset = {
          header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
          keys = {
            { key = "n", desc = "Novo arquivo", action = ":enew" },
            { key = "f", desc = "Buscar arquivo", action = function() require("telescope.builtin").find_files() end },
            { key = "g", desc = "Buscar no texto", action = function() require("telescope.builtin").live_grep() end },
            { key = "r", desc = "Arquivos recentes", action = function() require("telescope.builtin").oldfiles() end },
            { key = "e", desc = "Explorer", action = ":Neotree toggle" },
            { key = "s", desc = "Restaurar sessão", action = function() require("persistence").load() end },
            { key = "q", desc = "Sair", action = ":qa" },
          },
        },
        sections = {
          { section = "header", padding = 1 },
          { section = "keys", gap = 1, padding = 1 },
          { section = "recent_files", title = "Recentes", limit = 6, cwd = true, indent = 2, padding = 1 },
          { section = "startup" },
        },
      },
    },
  },
}
