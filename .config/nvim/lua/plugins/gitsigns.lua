-- Adds git related signs to the gutter, as well as utilities for managing changes
return {
  'lewis6991/gitsigns.nvim',
  opts = {
    -- See `:help gitsigns.txt`
    signs = {
      add = { text = '+' },
      change = { text = '~' },
      delete = { text = '_' },
      topdelete = { text = '‾' },
      changedelete = { text = '~' },
    },
    signs_staged = {
      add = { text = '+' },
      change = { text = '~' },
      delete = { text = '_' },
      topdelete = { text = '‾' },
      changedelete = { text = '~' },
    },
    on_attach = function(bufnr)
      local gs = require 'gitsigns'
      local map = function(mode, l, r, desc)
        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
      end

      map('n', 'gsj', gs.next_hunk, 'next hunk')
      map('n', 'gsk', gs.prev_hunk, 'prev hunk')
      map('n', 'gss', gs.stage_hunk, 'stage hunk')
      map('v', 'gss', function() gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'stage hunk')
      map('n', 'gsr', gs.reset_hunk, 'reset hunk')
      map('v', 'gsr', function() gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'reset hunk')
      map('n', 'gsS', gs.stage_buffer, 'stage buffer')
      map('n', 'gsR', gs.reset_buffer, 'reset buffer')
      map('n', 'gsu', gs.undo_stage_hunk, 'undo stage hunk')
      map('n', 'gsp', gs.preview_hunk, 'preview hunk')
      map('n', 'gsb', gs.blame_line, 'blame line')
      map('n', 'gsB', function() gs.blame_line { full = true } end, 'blame line (full)')
      map('n', 'gsd', gs.diffthis, 'diff this')
      map('n', 'gst', gs.toggle_deleted, 'toggle deleted')
    end,
  },
}
