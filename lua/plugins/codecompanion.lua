local cwd = vim.fn.getcwd()

-- Patterns that are auto-approved ONLY if no shell chaining is present
local whitelist = {
  -- allow grepping inside cwd (absolute paths only, as the final path argument)
  '^rg%s+[^/]-' .. vim.pesc(cwd) .. '%f[%s/\'"%z][^\'";&|`]*$',
  '^pytest%f[%s%z]', -- allow invoking pytest
  -- allow basic read-only git commands
  '^git%s+status%f[%s%z]',
  '^git%s+diff%f[%s%z]',
  -- allow invoking cmake
  '^cmake%f[%s%z]',
}

-- Patterns that trigger a warning + manual approval
local blacklist = {
  '%f[^%s/\'"=%z]%.%.%f[%s/\'"=%z]', -- any '..' path segment (covers 'cd ..', '../', '/..')
  -- command binaries (matches standalone or '/bin/<cmd>', ignores word suffixes and '--rm' flags)
  '%f[%w_-]rm%f[^%w_-]',
  '%f[%w_-]curl%f[^%w_-]',
  '%f[%w_-]wget%f[^%w_-]',
  '%f[%w_-]tar%f[^%w_-]',
  '%f[%w_-]unzip%f[^%w_-]',
  '%f[%w_-]ssh%f[^%w_-]',
  '%f[%w_-]sudo%f[^%w_-]',
}

local function has_shell_chaining(cmd)
  -- catch shell-chaing characters to detect ;, &, &&, |, ||, `, $()
  return cmd:match '[;&|`]' or cmd:match '%$%('
end

return {
  'olimorris/codecompanion.nvim',
  version = '^18.0.0',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
    'viespejo/cc-adapter-vertex-ai.nvim',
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
        vertex_fast = function()
          local vertex_gemini = require 'codecompanion.adapters.http.vertex-gemini'
          return require('codecompanion.adapters').extend(vertex_gemini, {
            name = 'vertex_fast',
            formatted_name = 'Vertex AI (Hydrogen)',
            env = {
              project_id = vim.env.GOOGLE_CLOUD_PROJECT,
              region = 'global',
            },
            schema = {
              model = {
                default = 'gemini-4-hydrogen',
                choices = { 'gemini-4-hydrogen' },
              },
            },
          })
        end,
        vertex_deep = function()
          local vertex_gemini = require 'codecompanion.adapters.http.vertex-gemini'
          return require('codecompanion.adapters').extend(vertex_gemini, {
            name = 'vertex_deep',
            formatted_name = 'Vertex AI (Carbon)',
            env = {
              project_id = vim.env.GOOGLE_CLOUD_PROJECT,
              region = 'global',
            },
            schema = {
              model = {
                default = 'gemini-4-carbon',
                choices = { 'gemini-4-carbon' },
              },
              reasoning_effort = {
                default = 'high',
              },
            },
          })
        end,
      },
    },
    interactions = {
      chat = {
        adapter = 'vertex_fast',
        tools = {
          ['cmd_runner'] = {
            opts = {
              allowed_in_yolo_mode = false,
              require_approval_before = function(tool)
                local cmd = (tool.args and tool.args.cmd) or ''

                -- 1. blacklist: warning banner + manual approval
                for _, pat in ipairs(blacklist) do
                  if cmd:match(pat) then
                    vim.notify('BLACKLISTED COMMAND: ' .. cmd, vim.log.levels.WARN)
                    return true
                  end
                end

                -- 2. whitelist: auto-approve only if no chaining
                if not has_shell_chaining(cmd) then
                  for _, pat in ipairs(whitelist) do
                    if cmd:match(pat) then
                      return false
                    end
                  end
                end

                -- 3. Everything else asks for manual approval
                return true
              end,
            },
          },
        },
      },
      inline = { adapter = 'vertex_fast' },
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
