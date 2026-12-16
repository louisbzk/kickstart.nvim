local function make_gemini_acp(cfg)
  return require('codecompanion.adapters').extend('gemini_cli', {
    name = cfg.name,
    formatted_name = cfg.formatted_name,
    commands = {
      default = { 'gemini', '--acp', '-m', cfg.model },
    },
    defaults = {
      auth_method = 'vertex-ai',
    },
    env = {
      GOOGLE_GENAI_USE_VERTEXAI = 'true',
      GOOGLE_CLOUD_PROJECT = cfg.project_id,
      GOOGLE_CLOUD_LOCATION = cfg.region or 'eu',
    },
  })
end

return {
  'olimorris/codecompanion.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
    'lalitmee/codecompanion-spinners.nvim',
    'j-hui/fidget.nvim',
  },
  opts = {
    adapters = {
      http = {
        opts = {
          -- Switch immediately with `ga` instead of opening a second model-picker menu
          show_model_choices = false,
        },
        gemini_acp_fast = function()
          return make_gemini_acp {
            name = 'gemini_acp_fast',
            formatted_name = 'Gemini ACP (Hydrogen)',
            project_id = vim.env.GOOGLE_CLOUD_PROJECT,
            region = 'global',
            model = 'gemini-4-hydrogen',
          }
        end,
        gemini_acp_deep = function()
          return make_gemini_acp {
            name = 'gemini_acp_deep',
            formatted_name = 'Gemini ACP (Carbon)',
            project_id = vim.env.GOOGLE_CLOUD_PROJECT,
            region = 'global',
            model = 'gemini-4-carbon',
            reasoning_effort = 'high',
          }
        end,
      },
    },
    interactions = {
      chat = {
        adapter = 'gemini_acp_fast',
      },
      inline = { adapter = 'gemini_acp_fast' },
    },
    extensions = {
      spinner = {
        opts = {
          style = 'fidget',
        },
      },
    },
  },
}
