-- Tela inicial ao abrir só "nvim" (sem arquivo), feita com snacks.dashboard
-- Merge com a spec do snacks em ui.lua (opts são mesclados pelo lazy)
-- nf(cp): caractere Nerd Font pelo código Unicode (evita colar glifo invisível)
local function nf(cp) return vim.fn.nr2char(cp) end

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
            { icon = nf(0xf067), key = "n", desc = "Novo arquivo", action = ":enew" },
            { icon = nf(0xf002), key = "f", desc = "Buscar arquivo", action = function() require("telescope.builtin").find_files() end },
            { icon = nf(0xf00e), key = "g", desc = "Buscar no texto", action = function() require("telescope.builtin").live_grep() end },
            { icon = nf(0xf1da), key = "r", desc = "Arquivos recentes", action = function() require("telescope.builtin").oldfiles() end },
            { icon = nf(0xf07c), key = "e", desc = "Explorer", action = ":Neotree toggle" },
            { icon = nf(0xf0c7), key = "s", desc = "Restaurar sessão", action = function() require("persistence").load() end },
            { icon = nf(0xf011), key = "q", desc = "Sair", action = ":qa" },
          },
        },
        -- Caminho sem "~": o snacks usa ":~" por padrão. ":." mostra relativo ao cwd, ou absoluto
        formats = {
          file = function(item)
            local fname = vim.fn.fnamemodify(item.file, ":.")
            local dir, file = fname:match("^(.*)/(.+)$")
            return dir and { { dir .. "/", hl = "dir" }, { file, hl = "file" } } or { { fname, hl = "file" } }
          end,
        },
        sections = {
          { section = "header", padding = 1 },
          { section = "keys", gap = 1, padding = 1 },
          { section = "recent_files", icon = nf(0xf017) .. " ", title = "Recentes", limit = 6, cwd = true, indent = 2, padding = 1 },
          { section = "startup", icon = nf(0xf0e7) .. " " },
        },
      },
    },
  },
}
