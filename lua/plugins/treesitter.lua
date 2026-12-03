-- Highlight, edit, and navigate code
-- nvim-treesitter `main` branch: full rewrite, requires Neovim 0.12+ and
-- tree-sitter-cli >= 0.26.1. Parsers install into stdpath('data')/site.
local parsers = {
  'bash',
  'html',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'query',
  'vim',
  'vimdoc',
  'go',
  'css',
  'typescript',
  'javascript',
  'tsx',
  'python',
  'c',
  'cpp',
  'yaml',
  'json',
  'dockerfile',
  'jsdoc',
}

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false, -- the plugin does not support lazy-loading
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').setup {}
    require('nvim-treesitter').install(parsers)

    -- 0.12 does not start the treesitter highlighter on its own.
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        -- Treesitter stalls on huge buffers; regex fallback is fine there.
        local name = vim.api.nvim_buf_get_name(args.buf)
        local stats = name ~= '' and vim.uv.fs_stat(name)
        if stats and stats.size > 1024 * 1024 then
          return
        end
        if vim.api.nvim_buf_line_count(args.buf) > 20000 then
          return
        end
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
