local lsp_zero = require('lsp-zero')

-- 1. Define Keymaps (This part is safe)
local on_attach = function(client, bufnr)
  lsp_zero.default_keymaps({buffer = bufnr})
end

-- 2. The "Nuclear" Native Starter
-- We use vim.lsp.start() directly. No plugins. No deprecation warnings.
local function start_server(opts)
  vim.api.nvim_create_autocmd('FileType', {
    pattern = opts.filetype,
    callback = function()
      local root = vim.fs.dirname(vim.fs.find({'.git', 'go.mod', 'Cargo.toml', 'package.json'}, { upward = true })[1])
      if root then
        vim.lsp.start({
          name = opts.name,
          cmd = opts.cmd,
          root_dir = root,
          on_attach = on_attach,
        })
      end
    end,
  })
end

-- 3. Start your servers
-- These use the binaries installed by Nix in your terminal.
start_server({ filetype = "go", name = "gopls", cmd = {"gopls"} })
start_server({ filetype = "rust", name = "rust_analyzer", cmd = {"rust-analyzer"} })
start_server({ filetype = "lua", name = "lua_ls", cmd = {"lua-language-server"} })
