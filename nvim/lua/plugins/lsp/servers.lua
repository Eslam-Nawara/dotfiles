local M = {}

M.setup = function()
  local lspconfig = require("lspconfig")

  local servers = {
    "gopls",
    "ts_ls",
    "lua_ls",
    "clangd",
    "bashls",
    "dockerls",
    "jsonls",
    "rust_analyzer",
    "ruff",
    "pyright"
  }

  local additional_config = {
    tsserver = {
      init_options = {
        preferences = {
          disableSuggestions = true,
        },
      },
    },

    lua_ls = {
      settings = {
        Lua = {
          runtime = {
            version = "LuaJIT",
          },
          diagnostics = {
            globals = { "vim" },
          },
          workspace = {
            -- Make the server aware of Neovim runtime files
            library = vim.api.nvim_get_runtime_file("", true),
            checkThirdParty = false,
          },
          -- Do not send telemetry data containing a randomized but unique identifier
          telemetry = {
            enable = false,
          },
        },
      },
    },

    ruff = {
      cmd = { "ruff", "server", "--preview" },
      filetypes = { "python" },
      root_dir = require("lspconfig").util.root_pattern("pyproject.toml", "setup.cfg", ".git"),
      init_options = {
        settings = {
          args = {}, -- optional CLI args
        },
      },
    },

    pyright = {
      settings = {
        venvPath = ".",
        venv = ".venv", -- or "venv", "env", depending on your setup
        python = {
          analysis = {
          },
        },
      },
    },
  }


  for _, server in ipairs(servers) do
    local default_config = {
      on_attach = M.on_attach,
      capabilities = M.capabilities,
      flags = M.lsp_flags,
    }

    if additional_config[server] ~= nil then
      for key, value in pairs(additional_config[server]) do
        default_config[key] = value
      end
    end

    lspconfig[server].setup(default_config)
  end
  lspconfig.eslint.setup({
    --- ...
    on_attach = function(client, bufnr)
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        command = "EslintFixAll",
      })
    end,
  })

  -- -- Setup auto command for Python files to run ruff check --fix on save
  -- vim.api.nvim_create_autocmd("BufWritePre", {
  --   pattern = "*.py",
  --   callback = function()
  --     local filename = vim.fn.expand("%:p")
  --     if filename ~= "" then
  --       vim.fn.jobstart({ "ruff", "check", "--fix", filename }, {
  --         on_exit = function(_, exit_code)
  --           if exit_code == 0 then
  --             vim.cmd("checktime")
  --           end
  --         end
  --       })
  --     end
  --   end,
  -- })
end
return M
