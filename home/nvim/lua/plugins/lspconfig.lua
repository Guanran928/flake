---@type LazyPluginSpec
return {
  "neovim/nvim-lspconfig",
  config = function()
    vim.lsp.enable({
      -- keep-sorted start
      "cssls",
      "gopls",
      "lua_ls",
      "nil_ls",
      "pyright",
      "rust_analyzer",
      "svelte",
      "tailwindcss",
      "ts_ls",
      -- keep-sorted end
    })
  end,
}
