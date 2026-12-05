if not vim.fn.has('nvim-0.6') then
    return
end

vim.g._ts_force_sync_parsing = true -- https://github.com/neovim/neovim/issues/32660

require("nvim-treesitter.install").compilers = { "gcc", "clang" }

require("nvim-treesitter").install {
    "lua",
    "vim",
    "vimdoc",
    -- QoL
    "markdown",
    "markdown_inline",
    "c",
    "cpp",
    "python",
    "rust",
    "kotlin",
    "ocaml",
}

vim.api.nvim_create_autocmd('FileType', {
    pattern = '*',
    callback = function() pcall(vim.treesitter.start) end,
})

require("nvim-treesitter-textobjects").setup({
    select = {
        -- Automatically jump forward to textobj, similar to targets.vim
        lookahead = true,
    },
})

local select = require("nvim-treesitter-textobjects.select")
for lhs, capture in pairs({
    af = "@function.outer",
    ["if"] = "@function.inner",
    ac = "@class.outer",
    ic = "@class.inner",
}) do
    vim.keymap.set({ "x", "o" }, lhs, function()
        select.select_textobject(capture, "textobjects")
    end)
end
