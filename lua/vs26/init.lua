local M = {}

M.config = {
    italic_comments = true,
    italic_keywords = true,
    italic_functions = false,
    italic_variables = true,
}

function M.setup(opts)
    M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

function M.load()
    if vim.g.colors_name then
        vim.cmd("hi clear")
    end

    vim.g.colors_name = "vs26"
    vim.o.termguicolors = true

    local palette = require("vs26.palette")
    local groups = require("vs26.groups").get(palette)

    for group, settings in pairs(groups) do
        vim.api.nvim_set_hl(0, group, settings)
    end
end

return M
