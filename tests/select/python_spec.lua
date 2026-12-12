local Runner = require('tests.select.common').Runner

local run = Runner:new(it, 'tests/select/python', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

describe('command equality Python:', function()
  run:compare_cmds('aligned_indent.py', { row = 1, col = 0, cmds = { 'daa', 'vaad', 'caa' } })
  run:compare_cmds('aligned_indent.py', { row = 1, col = 10, cmds = { 'dia', 'viad', 'cia' } })
  run:compare_cmds('aligned_indent.py', {
    row = 1,
    col = 0,
    cmds = {
      'diahx',
      'viadhx',
      'cia<bs>',
    },
  })
  -- select using built-in finds (f, F, t, T)
  run:compare_cmds('aligned_indent.py', { row = 1, col = 0, cmds = { 'dfi', 'vfid', 'cfi' } })
  -- repeatable move should work like default behavior (#699)
  run:compare_cmds('aligned_indent.py', { row = 1, col = 0, cmds = { 'dfn', 'd;' } })
  -- select using move
  run:compare_cmds('aligned_indent.py', { row = 1, col = 0, cmds = { 'd]a', 'v]ad', 'c]a' } })

  -- test correct @parameter.inner scoping
  run:compare_cmds('selection_mode.py', { row = 10, col = 22, cmds = { 'dia', 'df)' } })
  run:compare_cmds(
    'selection_mode.py',
    { row = 2, col = 4, cmds = { 'dam', 'dVam', 'vamd', 'Vamd' } }
  )
  run:compare_cmds('selection_mode.py', { row = 5, col = 8, cmds = { 'dVao', 'dao' } }, nil, false)

  -- `#offset!` keeps the comment marker out of @comment.inner
  run:compare_cmds('comment.py', { row = 1, col = 2, cmds = { 'dic', 'd$' } })
end)
