vim.pack.add {
  'https://github.com/nvim-neotest/nvim-nio',
  'https://github.com/antoinemadec/FixCursorHold.nvim',
  'https://github.com/nvim-neotest/neotest',
  'https://github.com/nvim-neotest/neotest-python',
}

local neotest = require 'neotest'

neotest.setup {
  adapters = {
    require 'neotest-python' {
      dap = { justMyCode = false },
      runner = 'pytest',
    },
  },
}

-- Testing keymaps (using <leader>n to avoid clashing with the <leader>t Toggle group)
vim.keymap.set('n', '<leader>nr', function() neotest.run.run() end, { desc = '[N]eotest: [R]un nearest test' })
vim.keymap.set('n', '<leader>nf', function() neotest.run.run(vim.fn.expand '%') end, { desc = '[N]eotest: Run [F]ile' })
vim.keymap.set('n', '<leader>nd', function() neotest.run.run { strategy = 'dap' } end, { desc = '[N]eotest: [D]ebug nearest test' })
vim.keymap.set('n', '<leader>ns', function() neotest.summary.toggle() end, { desc = '[N]eotest: Toggle [S]ummary' })
vim.keymap.set('n', '<leader>no', function() neotest.output.open { enter = true } end, { desc = '[N]eotest: Open [O]utput' })
