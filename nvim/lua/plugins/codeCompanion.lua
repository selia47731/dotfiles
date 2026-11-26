return {
  "olimorris/codecompanion.nvim",
  dependencies = {
  "nvim-lua/plenary.nvim",
  "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    interactions = {
      chat = {
        adapter = "ollama",
        slash_commands = {
          ["buffer"] = {
            opts = {
              provider = "snacks",
            },
          },
          ["file"] = {
            opts = {
              provider = "snacks",
            },
          },
          ["help"] = {
            opts = {
              provider = "snacks",
            },
          },
          ["symbols"] = {
            opts = {
              provider = "snacks",
            },
          },
        },
      },
      inline = {
        adapter = "ollama",
      },
      cmd = {
        adapter = "ollama",
      },
    },
    adapters = {
      http = {
        ollama = function()
          return require("codecompanion.adapters").extend("ollama", {
            schema = {
              model = {
                default = "gemma4:12b",
              },
              num_ctx = {
                default = 16384
              },
              num_predict = {
                order = 15,
                mapping = "parameters",
                type = "integer",
                optional = true,
                default = 8192,
                desc = "Maximum number of tokens to predict",
              },
            }
          })
        end
      },
    },
  },
  cconfig = function(_, opts)
    require("codecompanion").setup(opts)

    -- keymap
    vim.keymap.set("n", "<leader>ac", "<cmd>CodeCompanionChat<CR>", { desc = "AI Chat" })
    vim.keymap.set("v", "<leader>aa", "<cmd>CodeCompanionAction<CR>", { desc = "AI Action" })
  end
}
