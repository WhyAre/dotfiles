-- This file can be loaded by calling `lua require('plugins')` from your init.vim
-- Bootstrap, from https://lazy.folke.io/installation
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
    {
        'ThePrimeagen/harpoon',
        dependencies = {
            "nvim-lua/plenary.nvim"
        },
        event = 'VeryLazy',
        config = function()
            local mark = require("harpoon.mark")
            local ui = require("harpoon.ui")

            vim.keymap.set("n", "<leader>a", mark.add_file)
            vim.keymap.set("n", "<leader>h", ui.toggle_quick_menu)

            for i = 1, 5 do
                vim.keymap.set("n", string.format("<leader>%s", i), function() ui.nav_file(i) end,
                    { desc = string.format("Nav to file %s", i) })
            end
        end
    },

    {
        'catgoose/nvim-colorizer.lua',
        config = function()
            require 'colorizer'.setup()
        end
    },

    {
        "kylechui/nvim-surround",
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup()
        end
    },

    -- {
    --     'windwp/nvim-autopairs',
    --     event = 'InsertEnter',
    --     opts = {
    --         disable_in_macro = true,
    --         break_undo = false,
    --     },
    --     config = function(_, opts)
    --         -- Setup
    --         local npairs = require("nvim-autopairs")
    --         npairs.setup(opts)
    --
    --         -- Rules
    --         local Rule = require("nvim-autopairs.rule")
    --         local cond = require('nvim-autopairs.conds')
    --
    --         local rules = {
    --             Rule("$", "$", {"typst"})
    --                 :with_pair(cond.not_before_text('\\')),
    --
    --             -- Auto close triple quotes regardless of filetype
    --             -- Ref: https://github.com/windwp/nvim-autopairs/blob/2647cce4cb64fb35c212146663384e05ae126bdf/lua/nvim-autopairs/rules/basic.lua#L44-L48
    --             Rule("```", "```"):with_pair(cond.not_before_char('`', 3)),
    --             Rule("```.*$", "```"):only_cr():use_regex(true),  -- Handles fenced code blocks with optional language tag (e.g., ```python).
    --             Rule('"""', '"""'):with_pair(cond.not_before_char('"', 3)),
    --             Rule("'''", "'''"):with_pair(cond.not_before_char("'", 3)),
    --         }
    --
    --         npairs.add_rules(rules)
    --     end
    -- },

    { 'godlygeek/tabular', event = 'VeryLazy' },

    -- Colour
    'Tsuzat/NeoSolarized.nvim',
    {
        'projekt0n/github-nvim-theme',
        main = 'github-theme',
        opts = {
            options = {
                -- stdpath('cache') lives in the Windows temp dir, which gets wiped,
                -- deleting the compiled themes while leaving the hash file behind.
                compile_path = vim.fs.joinpath(vim.fn.stdpath('data'), 'github-theme'),
                styles = {
                    comments = 'NONE',
                    keywords = 'NONE',
                    functions = 'NONE',
                    variables = 'NONE',
                },
            },
        },
    },
    'folke/tokyonight.nvim',
    { "catppuccin/nvim", name = "catppuccin" },
    'bluz71/vim-nightfly-colors',
    'Shatur/neovim-ayu',
    'Mofiqul/vscode.nvim',
    'EdenEast/nightfox.nvim',
    "aktersnurra/no-clown-fiesta.nvim",
    {
        'navarasu/onedark.nvim',
        config = function()
            require 'onedark'.setup({
                -- 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer', 'light'
                style = 'dark',
            })
        end

    },

    -- Status line
    {
        'nvim-lualine/lualine.nvim',
        -- event = "VeryLazy",
        config = function()
            require('lualine').setup {
                options = {
                    icons_enabled = false,
                    component_separators = { left = '', right = '' },
                    section_separators = { left = '', right = '' },
                },
            }
        end
    },

    -- LSP
    {
        'nvimtools/none-ls.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function()
            require 'whyare.null_ls'
        end,
    },

    {
        'neovim/nvim-lspconfig',
        config = function()
            require 'whyare.lsp'
        end
    },

    {
        'stevearc/conform.nvim',
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    python = { "ruff_organize_imports", "ruff_format" },
                    -- python = { "isort", "black" },
                    typescript = { "prettier" },
                    typescriptreact = { "prettier" },
                },
                format_on_save = {
                    -- These options will be passed to conform.format()
                    timeout_ms = 1000,
                    lsp_format = "fallback"
                },
            })
        end,
    },

    -- Treesitter
    {
        'nvim-treesitter/nvim-treesitter',
        dependencies = {
            'nvim-treesitter/nvim-treesitter-context',
            'nvim-treesitter/nvim-treesitter-textobjects',
        },
        branch = "main",
        build = ":TSUpdate",
        lazy = false,
        config = function()
            require('whyare.treesitter')
        end,
    },

    {
        'nvim-treesitter/nvim-treesitter-textobjects',
        branch = "main"
    },

    -- Autocompletion
    {
        'hrsh7th/nvim-cmp',
        event = 'InsertEnter',
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-nvim-lua",
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-nvim-lsp-signature-help",

            'L3MON4D3/LuaSnip',
        },
        config = function()
            require('whyare.nvim_cmp')
        end
    },

    -- Snippets LuaSnip (with nvim-cmp support)
    {
        'L3MON4D3/LuaSnip',
        event = 'InsertEnter',
        dependencies = {
            'rafamadriz/friendly-snippets'
        },
        config = function()
            require 'whyare.luasnip'
        end
    },

    -- Others
    {
        'numToStr/Comment.nvim',
        event = 'VeryLazy',
        config = function()
            require('Comment').setup()
        end
    },

    {
        'dstein64/vim-startuptime',
        cmd = 'StartupTime',
    },

    -- Git
    {
        'lewis6991/gitsigns.nvim',
        event = "VeryLazy",
        dependencies = {
            'nvim-lua/plenary.nvim',
        },
        config = function()
            require('gitsigns').setup {
                current_line_blame = true,
            }
        end
    },
    {
        'sindrets/diffview.nvim',
        event = 'VeryLazy',
        config = function()
            require("diffview").setup({
                use_icons = false,
            })
        end
    },

    {
        'j-hui/fidget.nvim',
        -- https://github.com/j-hui/fidget.nvim#installation
        event = 'VeryLazy',
        config = function()
            require("fidget").setup()
        end
    },
    {
        'stevearc/aerial.nvim',
        event = 'VeryLazy',
        config = function()
            require("aerial").setup()
        end
    },

    {
        'lervag/vimtex',
        ft = "tex"
    },

    {
        "whyare/img-clip.nvim",
        event = "BufEnter",
        opts = {
            filetypes = {
                typst = {
                    template = [[
#figure(
  image("$FILE_PATH"),
  caption: [$LABEL],
) <fig-$LABEL>
    ]],
                },
            },
        },
        keys = {
            -- suggested keymap
            { "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste clipboard image" },
        },
    },

    {
        'folke/todo-comments.nvim',
        event = 'VeryLazy',
        dependencies = { 'nvim-lua/plenary.nvim' },
        opts = { signs = false }
    },

    'mfussenegger/nvim-jdtls',

    {
        "scalameta/nvim-metals",
        ft = { "scala", "sbt", "java" },
        opts = function()
            local metals_config = require("metals").bare_config()
            metals_config.init_options.statusBarProvider = "off"
            return metals_config
        end,
        config = function(self, metals_config)
            local nvim_metals_group = vim.api.nvim_create_augroup("nvim-metals", { clear = true })
            vim.api.nvim_create_autocmd("FileType", {
                pattern = self.ft,
                callback = function()
                    require("metals").initialize_or_attach(metals_config)
                end,
                group = nvim_metals_group,
            })
        end
    },

    {
        'mfussenegger/nvim-dap',
        config = function()
            require("dapui").setup()

            vim.keymap.set("n", "<F1>", require'dap'.toggle_breakpoint)
            vim.keymap.set("n", "<F2>", require'dap'.continue)
            vim.keymap.set("n", "<F3>", require'dap'.step_over)
            vim.keymap.set("n", "<F4>", require'dap'.step_into)

            local dap = require('dap')
            dap.adapters.lldb = {
                type = 'executable',
                command = 'lldb-dap', -- adjust as needed, must be absolute path
                name = 'lldb'
            }

            dap.configurations.cpp = {
                {
                    name = 'Launch',
                    type = 'lldb',
                    request = 'launch',
                    program = function()
                        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
                    end,
                    cwd = '${workspaceFolder}',
                    stopOnEntry = false,
                    args = {},

                    -- 💀
                    -- if you change `runInTerminal` to true, you might need to change the yama/ptrace_scope setting:
                    --
                    --    echo 0 | sudo tee /proc/sys/kernel/yama/ptrace_scope
                    --
                    -- Otherwise you might get the following error:
                    --
                    --    Error on launch: Failed to attach to the target process
                    --
                    -- But you should be aware of the implications:
                    -- https://www.kernel.org/doc/html/latest/admin-guide/LSM/Yama.html
                    -- runInTerminal = false,
                },
            }
        end
    },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {"mfussenegger/nvim-dap", "nvim-neotest/nvim-nio"},
        config = function()
            local dap, dapui = require("dap"), require("dapui")
            dapui.setup()

            dap.listeners.before.attach.dapui_config = function()
                dapui.open()
            end
            dap.listeners.before.launch.dapui_config = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated.dapui_config = function()
                dapui.close()
            end
            dap.listeners.before.event_exited.dapui_config = function()
                dapui.close()
            end
        end
    },

    {
        'chomosuke/typst-preview.nvim',
        ft = 'typst',
        version = '1.*',
        opts = {
            dependencies_bin = {
                ['tinymist'] = 'tinymist',
                ['websocat'] = nil
            },
        },
    },

    {
      "epwalsh/obsidian.nvim",
      version = "*",  -- recommended, use latest release instead of latest commit
      lazy = true,
      ft = "markdown",
      dependencies = {
        -- Required.
        "nvim-lua/plenary.nvim",
      },
      opts = {
        disable_frontmatter = true,
        ui = {
          enable = false
        },
        workspaces = {
          {
            name = "yes",
            path = "~/vaults/notes/",
          },
        },
      },
    },

    {
      "mikavilpas/yazi.nvim",
      event = "VeryLazy",
      dependencies = {
        "folke/snacks.nvim"
      },
      keys = {
        {
          "<leader>e",
          "<cmd>Yazi<cr>",
          desc = "Open yazi at the current file",
        },
        {
          -- Open in the current working directory
          "<leader>cw",
          "<cmd>Yazi cwd<cr>",
          desc = "Open the file manager in nvim's working directory",
        },
      },

      opts = {
        -- if you want to open yazi instead of netrw, see below for more info
        open_for_directories = true,
        keymaps = {
          show_help = "<f1>",
        },
      },
      -- 👇 if you use `open_for_directories=true`, this is recommended
      init = function()
        -- More details: https://github.com/mikavilpas/yazi.nvim/issues/802
        -- Disables netrw, because 
        vim.g.loaded_netrw = 1
        vim.g.loaded_netrwPlugin = 1
      end,
    },

    {
        "NMAC427/guess-indent.nvim",
        opts = {},
    },

    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        opts = {
            bigfile = { enabled = true },
            quickfile = {
                enabled = false,
                exclude = { "lua", "vim", "vimdoc", "markdown",
                    "markdown_inline", "c", "cpp", "python", "rust" }
            },
        },
        keys = {
            { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
            { "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
            { "<leader>fg", function() Snacks.picker.git_files() end, desc = "Find Git Files" },
            { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
            { "<leader>fm", function() Snacks.picker.marks() end, desc = "Marks" },
            { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
            { "<leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
            { "<leader>.", function() Snacks.explorer() end, desc = "File Explorer" },

            -- LSP
            { "<leader>ld", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
            { "<leader>lD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
            { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
            { "<c-]>", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
            { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
            { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
            -- { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
        },
    },

    {
        'nvimdev/template.nvim',
        cmd = {'Template', 'TemProject'},
        config = function()
            require('template').setup({
                temp_dir = vim.fs.joinpath(vim.fn.stdpath('config'), 'templates')
            })
        end
    },

    -- {
    --     'github/copilot.vim',
    --     init = function()
    --         vim.g.copilot_enabled = false
    --     end,
    --     config = function()
    --         vim.keymap.set('i', '<M-y>', 'copilot#Accept("\\<CR>")', {
    --             expr = true,
    --             replace_keycodes = false
    --         })
    --         vim.g.copilot_no_tab_map = true
    --     end
    -- },
}

require("lazy").setup(plugins)
