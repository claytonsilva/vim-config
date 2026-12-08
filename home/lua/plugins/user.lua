-- every spec file under the "plugins" directory will be loaded automatically by lazy.nvim
--
-- In your plugin files, you can:
-- * add extra plugins
-- * disable/enabled LazyVim plugins
-- * override the configuration of LazyVim plugins

local function return_tflint_path()
  -- luacheck: ignore 113
  -- This function can be used to return the path to tflint
  -- It can be customized based on your environment
  if vim.fn.has("macunix") == 1 then
    -- Check if tflint is installed via Homebrew on macOS
    if vim.fn.executable("/opt/homebrew/bin/tflint") == 1 then
      return "/opt/homebrew/bin/tflint"
    elseif vim.fn.executable("/usr/local/bin/tflint") == 1 then
      return "/usr/local/bin/tflint"
    end
  else
    -- For other systems, you can specify a different path or leave it empty
    return vim.env.HOME .. "/.local/bin/tflint"
  end
end

return {
  -- migrated from lunarvim
  {
    "nvim-neotest/neotest-python",
    "nvim-neotest/neotest-go",
    "nvim-neotest/neotest-jest",
    "nvim-neotest/nvim-nio",
    "antoinemadec/FixCursorHold.nvim",
    "nvim-neotest/neotest-plenary",
  },
  -- diff tool
  { "akinsho/git-conflict.nvim", version = "*", config = true },
  -- linters and formarters (efm instead null-ls)
  {
    "creativenull/efmls-configs-nvim",
    version = "v1.9.0",
    dependencies = { "neovim/nvim-lspconfig" },
  },
  {
    "JannoTjarks/tflint.nvim",
    version = "*",
    dependencies = {
      "neovim/nvim-lspconfig",
    },
    lazy = true,
    ft = "terraform",
    config = function()
      require("tflint").setup({
        tflint_path = return_tflint_path(),
      })
    end,
  },
  -- dap suites
  "mfussenegger/nvim-dap-python",
  "leoluz/nvim-dap-go",
  -- misc lsp helpers
  {
    "olexsmir/gopher.nvim",
    ft = "go",
    -- branch = "develop"
    -- (optional) will update plugin's deps on every update
    opts = {},
  },
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function()
      -- luacheck: ignore 113
      vim.fn["mkdp#util#install"]()
    end,
  },
  -- cheatsheet
  {
    "sudormrfbin/cheatsheet.nvim",

    dependencies = {
      { "nvim-telescope/telescope.nvim" },
      { "nvim-lua/popup.nvim" },
      { "nvim-lua/plenary.nvim" },
    },
  },
  -- LazyVim extra lang.terraform registra terraform_validate no nvim-lint.
  -- Sem .terraform ou com terraform indisponível (ex.: tenv/.terraform-version),
  -- o validate não retorna JSON e o parser padrão mostra "Parser failed" ao abrir .tf.
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        terraform_validate = {
          condition = function(ctx)
            local dir = vim.fn.fnamemodify(ctx.filename, ":h")
            return vim.fn.isdirectory(dir .. "/.terraform") == 1
          end,
          parser = function(output, bufnr)
            if not output:match("^%s*{") then
              return {
                {
                  lnum = 0,
                  col = 0,
                  message = "terraform validate: saída não-JSON (tenv/terraform ou init)",
                  severity = vim.diagnostic.severity.WARN,
                },
              }
            end

            local linter = require("lint.linters.terraform_validate")()
            local ok, diagnostics = pcall(linter.parser, output, bufnr)
            if ok then
              return diagnostics
            end

            return {
              {
                lnum = 0,
                col = 0,
                message = "terraform validate: falha ao interpretar JSON",
                severity = vim.diagnostic.severity.WARN,
              },
            }
          end,
        },
      },
    },
  },
}
