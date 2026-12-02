return {
  {
    'esmuellert/codediff.nvim',
    cmd = 'CodeDiff',
    opts = {
      diff = { compute_moves = true },
      explorer = {
        position = 'bottom',
        view_mode = 'tree', -- start in tree view (same as pressing `i`)
      },
    },
  },
}

-- vim: ts=2 sts=2 sw=2 et
