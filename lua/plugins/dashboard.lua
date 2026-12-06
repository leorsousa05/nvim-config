-- Tela inicial ao abrir só "nvim" (sem arquivo). lazy=false pro VimEnter pegar
return {
  { "echasnovski/mini.starter", lazy = false,
    config = function()
      local starter = require("mini.starter")
      starter.setup({
        header = [[
███╗   ██╗██╗   ██╗██╗███╗   ███╗
████╗  ██║██║   ██║██║████╗ ████║
██╔██╗ ██║██║   ██║██║██╔████╔██║
██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝]],
        items = {
          starter.sections.recent_files(5, true),
          { name = "Novo arquivo", action = "enew", section = "Ações" },
          { name = "Buscar arquivo", action = function() require("telescope.builtin").find_files() end, section = "Ações" },
          { name = "Buscar no texto", action = function() require("telescope.builtin").live_grep() end, section = "Ações" },
          { name = "Explorer", action = "Neotree toggle", section = "Ações" },
          { name = "Sair", action = "qa", section = "Ações" },
        },
        content_hooks = {
          starter.gen_hook.adding_bullet(),
          starter.gen_hook.aligning("center", "center"),
        },
      })
    end,
  },
}
