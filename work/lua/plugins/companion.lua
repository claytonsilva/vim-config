-- Available models (copilot adapter):
--   claude-sonnet-4   → Claude Sonnet 4 (default)
--   claude-opus-4-5   → Claude Opus 4.5
--   gpt-4o            → GPT-4o
--   gpt-4.1           → GPT-4.1
local model = "claude-sonnet-4.5"

local adapter = { name = "copilot", model = model }

local mcphub = {
  callback = "mcphub.extensions.codecompanion",
  opts = {
    -- MCP Tools
    make_tools = true, -- Make individual tools (@server__tool) and server groups (@server) from MCP servers
    show_server_tools_in_chat = true, -- Show individual tools in chat completion (when make_tools=true)
    add_mcp_prefix_to_tool_names = false, -- Add mcp__ prefix (e.g `@mcp__github`, `@mcp__neovim__list_issues`)
    show_result_in_chat = true, -- Show tool results directly in chat buffer
    format_tool = nil, -- function(tool_name:string, tool: CodeCompanion.Agent.Tool) : string Function to format
    -- MCP Resources
    make_vars = false, -- Convert MCP resources to #variables for prompts
    -- MCP Prompts
    make_slash_commands = true, -- Add MCP prompts as /slash commands
  },
}

return {
  {
    "olimorris/codecompanion.nvim",
    opts = {
      interactions = {
        chat = { adapter = adapter },
        inline = { adapter = adapter },
        cmd = { adapter = adapter },
      },
      memory = {
        opts = {
          chat = {
            default_memory = { "default" },
          },
        },
      },
      extensions = { mcphub = mcphub },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      {
        "ravitemer/mcphub.nvim",
        dependencies = {
          "nvim-lua/plenary.nvim",
        },
        config = function()
          require("mcphub").setup()
        end,
      },
    },
  },
  {
    "HakonHarnes/img-clip.nvim",
    opts = {
      filetypes = {
        codecompanion = {
          prompt_for_file_name = false,
          template = "[Image]($FILE_PATH)",
          use_absolute_path = true,
        },
      },
    },
  },
}
