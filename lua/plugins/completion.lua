
return {
  {
    "hrsh7th/nvim-cmp",
    event = { "InsertEnter" },
    dependencies = {
      "hrsh7th/cmp-buffer",          -- source for text in buffer
      "hrsh7th/cmp-path",            -- source for file system paths
      -- "hrsh7th/cmp-omni",
      "L3MON4D3/LuaSnip",            -- snippet engine
      "saadparwaiz1/cmp_luasnip",    -- for luasnip completion source for nvim-cmp
      "rafamadriz/friendly-snippets",
    },
    config = function()
      local cmp = require("cmp")
      local types = require('cmp.types')
      local luasnip = require("luasnip")
      require("luasnip.loaders.from_vscode").lazy_load()
      luasnip.filetype_extend("blade", {"html", "php"})
      luasnip.filetype_extend("vue", {"html"})
      cmp.setup({
        completion = {
          completeopt = "menu,menuone,preview,noselect",
        },
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = types.cmp.SelectBehavior.Select }), -- previous suggestion
          ["<C-n>"] = cmp.mapping.select_next_item({ behavior = types.cmp.SelectBehavior.Select }), -- previous suggestion
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),    -- previous suggestion
          ["<C-f>"] = cmp.mapping.scroll_docs(4),     -- previous suggestion
          ["<C-Space>"] = cmp.mapping.complete(),     -- show completion suggestion
          ['<C-e>'] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = false }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
          -- {
          --   name = 'omni',
          --   option = {
          --     disable_omnifuncs = { 'v:lua.vim.lsp.omnifunc' }
          --   }
          -- },
        }),
      })

      vim.keymap.set({ "i" }, "<C-k>", function() luasnip.expand() end, { silent = true })
      vim.keymap.set({ "i", "s" }, "<C-l>", function() luasnip.jump(1) end, { silent = true })
      vim.keymap.set({ "i", "s" }, "<C-j>", function() luasnip.jump(-1) end, { silent = true })

    end,
  },
}
