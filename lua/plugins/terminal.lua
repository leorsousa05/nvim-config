-- Terminal flutuante ou embaixo, sem sair do nvim
return {
  { "akinsho/toggleterm.nvim", version = "*", cmd = "ToggleTerm",
    keys = {
      { "<C-\\>", "<cmd>ToggleTerm<cr>", desc = "Terminal" },
    },
    opts = { open_mapping = [[<C-\>]], direction = "float", float_opts = { border = "curved" } },
  },
}
