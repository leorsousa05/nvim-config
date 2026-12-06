-- Treesitter: highlight por parser (branch main, API nova)
return {
  { "nvim-treesitter/nvim-treesitter", branch = "main", lazy = false, build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({
        "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
        "bash", "json", "python", "javascript", "typescript", "html", "css", "c",
      })
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(ev) pcall(vim.treesitter.start, ev.buf) end,
      })
    end,
  },
}
