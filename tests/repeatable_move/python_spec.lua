local Runner = require('tests.repeatable_move.common').Runner

local run = Runner:new(it, 'tests/repeatable_move/python', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

describe('builtin find Python:', function()
  describe('repeat:', function()
    run:builtin_find('aligned_indent.py', { row = 1, char = 'n' })
  end)

  describe('forced repeat:', function()
    run:forced_find('aligned_indent.py', { row = 1, char = 'n' })
  end)
end)

describe('end moves in Python:', function()
  local move = require('nvim-treesitter-textobjects.move')

  before_each(function()
    vim.cmd.edit('tests/repeatable_move/python/unicode_end.py')
    vim.keymap.set('n', ']g', function()
      move.goto_next_end('@assignment.outer')
    end, { buffer = true })
    vim.keymap.set('n', '[g', function()
      move.goto_previous_end('@assignment.outer')
    end, { buffer = true })
  end)

  it('moves forward past multibyte and combining characters', function()
    vim.api.nvim_win_set_cursor(0, { 1, 0 })
    for row = 1, 5 do
      vim.cmd.normal(']g')
      assert.are.same({ row, 8 }, vim.api.nvim_win_get_cursor(0))
    end
  end)

  it('moves backward to the start of the final character', function()
    vim.api.nvim_win_set_cursor(0, { 5, 0 })
    for row = 4, 1, -1 do
      vim.cmd.normal('[g')
      assert.are.same({ row, 8 }, vim.api.nvim_win_get_cursor(0))
    end
  end)
end)
