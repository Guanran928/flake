---@type LazyPluginSpec
return {
  "A7Lavinraj/fyler.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    extensions = {
      git = { enabled = true, inline = false },
    },
    integrations = {
      icon = "nvim_web_devicons",
    },
    ui = {
      hidden_items = {},
      indent_guides = true,
    },
  },
  keys = {
    {
      "<leader>e",
      function()
        require("fyler").open({ kind = "floating" })
      end,
      desc = "Open Fyler View",
    },
  },
}
