return {
  "neovim/nvim-lspconfig",
  opts = {
    diagnostics = {
      underline = false,
    },
    servers = {
      luau_lsp = { enabled = false },
    },
  },
}
