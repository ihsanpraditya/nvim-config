return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      { "antosha417/nvim-lsp-file-operations", config = true },
    },
    config = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
          -- Buffer local mappings.
          -- See `:help vim.lsp.*` for documentation on any of the below functions
          local opts = { buffer = ev.buf, silent = true }
          local keymap = vim.keymap

          -- set keybinds
          opts.desc = "Show LSP references"
          keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts) -- show definition, references

          opts.desc = "Go to declaration"
          keymap.set("n", "gD", vim.lsp.buf.declaration, opts) -- go to declaration

          opts.desc = "Show LSP definitions"
          keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts) -- show lsp definitions

          opts.desc = "Show LSP implementations"
          keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts) -- show lsp implementations

          -- opts.desc = "Show LSP type definitions"
          -- keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts) -- show lsp type definitions

          -- opts.desc = "See available code actions"
          -- keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts) -- see available code actions, in visual mode will apply to selection

          -- commented due to official keymap: grn
          -- opts.desc = "Smart rename"
          -- keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename

          -- opts.desc = "Show buffer diagnostics"
          -- keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts) -- show  diagnostics for file
          --
          -- opts.desc = "Show line diagnostics"
          -- keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts) -- show diagnostics for line

          opts.desc = "Go to previous diagnostic"
          keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, opts) -- jump to previous diagnostic in buffer

          opts.desc = "Go to next diagnostic"
          keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, opts) -- jump to next diagnostic in buffer

          opts.desc = "Show error in float window"
          keymap.set("n", "[e", vim.diagnostic.open_float, opts)

          opts.desc = "Add error to location list"
          keymap.set("n", "]e", vim.diagnostic.setloclist, opts)

          opts.desc = "Show documentation for what is under cursor"
          keymap.set("n", "K", vim.lsp.buf.hover, opts) -- show documentation for what is under cursor

          -- opts.desc = "Restart LSP"
          -- keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts) -- mapping to restart lsp if necessary
        end,
      })

      vim.diagnostic.config({
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "✘ ",
            [vim.diagnostic.severity.WARN] = "▲ ",
            [vim.diagnostic.severity.HINT] = "⚑ ",
            [vim.diagnostic.severity.INFO] = "» ",
          },
        },
      })

      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      vim.lsp.config("astro", {
        init_options = {
          typescript = {
            tsdk = '/home/sanArch/.nvm/versions/node/v22.11.0/lib/node_modules/typescript/lib'
          },
        },
      })

      -- vim.lsp.config('dcmls', {})

      vim.lsp.config('denols', {
        root_dir = require("lspconfig").util.root_pattern({"deno.json", "deno.jsonc"}),
      })

      vim.lsp.config('emmet_ls', {
        filetypes = { 'html', 'typescriptreact', 'javascriptreact', 'css', 'sass', 'scss', 'less', 'svelte' },
      })

      -- vim.lsp.config('gopls', {})

      -- PHP
      -- docs: https://github.com/bmewburn/intelephense-docs/blob/master/installation.md
      -- https://github.com/neovim/nvim-lspconfig/blob/master/lsp/intelephense.lua
      -- vim.lsp.config('intelephense', {
      --   filetypes = { 'php', 'blade', 'php_only' },
      --   settings = {
      --     intelephense = {
      --       files = {
      --         maxSize = 1000000,
      --         associations = { '*.php', '*.phtml', '*.blade.php' }
      --       },
      --       maxMemory = 256,
      --       completion = {
      --         enable = true
      --       },
      --       format = {
      --         enable = true
      --       },
      --       environment = {
      --         includePaths = {
      --           vim.fs.joinpath(vim.fn.getcwd(), '_ide_helper.php')
      --         }
      --       },
      --       stubs = {
      --         'standard',
      --         'Core',
      --         'date',
      --         'phpunit',
      --         'laravel',
      --         'pcre',
      --         'intl'
      --       },
      --       diagnostics = {
      --         enable = true,
      --         run = 'onType', -- onType | onSave
      --         -- undefinedMethods = false
      --       },
      --     },
      --   },
      -- })
      -- vim.lsp.config('phpactor', {})
      -- vim.lsp.config('laravel-ls', {})

      -- https://github.com/neovim/nvim-lspconfig/blob/master/lsp/texlab.lua
      -- https://github.com/latex-lsp/texlab
      -- vim.lsp.config('texlab', {})

      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            diagnostics = {
              globals = { 'vim' }
            },
            completion = {
              callSnippet = "Replace",
            },
          }
        },
      })

      -- vim.lsp.config('svelte', {})

      -- vim.lsp.config('texlab', {})

      vim.lsp.config('ts_ls', {
        root_dir = require("lspconfig").util.root_pattern({ "package.json", "tsconfig.json" }),
        single_file_support = false,
      })

      -- vim.lsp.config('vue_ls', {})
    end,
  },
}
