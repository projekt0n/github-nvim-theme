if vim.fn.has('nvim-0.9.0') == 0 or vim.fn.has('nvim-0.9.0') == false then
  return
end

describe('config > options > cursor', function()
  before_each(function()
    require('github-theme.util.reload')(true)
  end)

  it('should not set `guicursor` when disabled', function()
    require('github-theme').setup()
    vim.cmd.colorscheme({ args = { 'github_light' } })
    assert.is_false(require('github-theme.config').options.cursor)
    assert.is_not.match('%-Cursor', vim.o.guicursor)
  end)

  it('should reference the `Cursor` highlight groups when enabled', function()
    require('github-theme').setup({ options = { cursor = true } })
    vim.cmd.colorscheme({ args = { 'github_light' } })
    assert.is_true(require('github-theme.config').options.cursor)
    assert.is.match('block%-Cursor/lCursor', vim.o.guicursor)
    assert.is.match('ver25%-Cursor', vim.o.guicursor)
  end)
end)