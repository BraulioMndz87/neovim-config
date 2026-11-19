return {
  'nvim-lualine/lualine.nvim',
  config = function()
    require('lualine').setup({
      options  = {
        theme = 'everforest',
      },
      dependencies = {
          "nvim-tree/nvim-web-devicons",
      }
    })
  end
}
