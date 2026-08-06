return {
  {
    -- available builtins config
    -- https://github.com/nvimtools/none-ls.nvim/blob/main/doc/BUILTINS.md
    "nvimtools/none-ls.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local is_android = vim.fn.has('android') == 1
      -- local has_selene = vim.fn.executable("selene") == 1
      -- local has_stylua = vim.fn.executable("stylua") == 1
      -- local has_blade_formatter = vim.fn.executable("blade-formatter") == 1
      local null_ls = require("null-ls")
      local sources = {
        -- formatters
        -- has_stylua and null_ls.builtins.formatting.stylua or nil, -- Lua
        -- has_blade_formatter and null_ls.builtins.formatting.blade_formatter or nil,
        -- null_ls.builtins.formatting.dart_format,
        null_ls.builtins.formatting.phpcsfixer,
        null_ls.builtins.formatting.pint,  -- PHP code style fixer for minimalists
        null_ls.builtins.formatting.prettier, -- opinionated formatter
        null_ls.builtins.formatting.goimports, -- Updates Go import lines, adding missing ones and removing unreferenced ones
        -- null_ls.builtins.formatting.google_java_format, -- Java

        -- code actions
        null_ls.builtins.code_actions.gitsigns,

        -- hover
        null_ls.builtins.hover.printenv,

        -- common linters
        null_ls.builtins.diagnostics.staticcheck, -- Golang

        -- Java linters
        -- null_ls.builtins.diagnostics.checkstyle.with({
        --   extra_args = { "-c", "/google_checks.xml" }, -- or "/sun_checks.xml" or path to self written rules
        -- }),

        -- php linters
        null_ls.builtins.diagnostics.phpcs.with({}),
        -- null_ls.builtins.diagnostics.phpmd.with({
        --   extra_args = { 
        --     vim.fn.getcwd() .. "/phpmd.xml"  -- Current project root
        --   }
        -- }),
        -- null_ls.builtins.diagnostics.phpmd.with({
        --   args = { "$FILENAME", "json", vim.fn.getcwd() .. "/phpmd.xml" }
        -- }),
        -- null_ls.builtins.diagnostics.phpstan.with({
        --   command = "vendor/bin/phpstan",
        --   args = { "analyse", "--error-format", "raw", "--no-progress", "--memory-limit", "1G" },
        --   to_temp_file = false,  -- Important for Symfony
        --   diagnostics_on_save = true,
        --   condition = function(utils)
        --     return utils.root_has_file({ "composer.json", "phpstan.dist.neon" })
        --   end,
        -- }),
      }

      -- selene linters
      -- if not is_android and has_selene then
      --   table.insert(sources, null_ls.builtins.diagnostics.selene)
      -- end

      null_ls.setup({
        debug = true,
        sources = sources
      })
    end,
  },
}
