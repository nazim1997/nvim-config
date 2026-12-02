-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

---@module 'lazy'
---@type LazySpec
return {
  'nvim-neo-tree/neo-tree.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons', -- not strictly required, but recommended
    'MunifTanjim/nui.nvim',
  },
  lazy = false,
  keys = {
    { '<leader>e', '<CMD>Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
  },
  ---@module 'neo-tree'
  ---@type neotree.Config
  opts = {
    filesystem = {
      hijack_netrw_behavior = 'disabled', -- i use oil.nvim as a default fullscreen file manager
      filtered_items = {
        visible = true, -- without this the flags below only change what `H` toggles to
        hide_dotfiles = false,
        hide_gitignored = false,
        hide_hidden = false,
      },
      -- source-level mappings override the global `window.mappings` below
      window = {
        mappings = {
          ['i'] = 'open',
          ['gi'] = 'show_file_details',
        },
      },
    },
    buffers = {
      window = {
        mappings = {
          ['i'] = 'open',
          ['gi'] = 'show_file_details',
        },
      },
    },
    git_status = {
      window = {
        mappings = {
          ['i'] = 'open',
          ['gi'] = 'show_file_details',
        },
      },
    },
    window = {
      mappings = {
        ['<leader>e'] = 'close_window',
        ['i'] = 'open',
        ['gi'] = 'show_file_details',
      },
    },
  },
}
