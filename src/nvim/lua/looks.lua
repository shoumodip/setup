vim.g.gruvbox_material_disable_italic_comment  = true
vim.g.gruvbox_material_diagnostic_virtual_text = "colored"

vim.cmd([[
    colorscheme gruvbox-material
    highlight! link String TSString
    highlight! link Delimiter Grey

    highlight! link Pmenu Normal
    highlight! link PmenuExtra Comment
    highlight! link PmenuBorder WinSeparator

    highlight! link BlinkCmpDoc Normal
    highlight! link BlinkCmpDocBorder WinSeparator
    highlight! link BlinkCmpDocSeparator WinSeparator
    highlight! link BlinkCmpMenuBorder WinSeparator

    highlight! ErrorMsg gui=bold
]])

vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("highlight_yank", {clear = true}),
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.opt.pumborder  = "rounded"
vim.opt.statusline = "%{%v:lua.require('looks').statusline()%}"

return {
    statusline = function ()
        local components = {}

        -- Mode
        do
            local modes = {
                ["n"]   = "N",
                ["c"]   = "C",
                ["i"]   = "I",
                ["t"]   = "T",
                ["R"]   = "R",

                ["v"]   = "V",
                ["V"]   = "V",
                ["\22"] = "V",

                ["s"]   = "S",
                ["S"]   = "S",
                ["\19"] = "S"
            }

            table.insert(components, {
                value = modes[vim.fn.mode():sub(1, 1)] or "?",
                style = "WarningMsg"
            })
        end

        -- File Name
        do
            table.insert(components, {
                value = "%f",
                style = vim.bo.modified and "Title" or "DefinitionPreviewTitle"
            })
        end

        -- Git
        do
            local branch = vim.fn.FugitiveStatusline()
            if branch ~= "" then
                table.insert(components, {
                    value = " "..branch:sub(6, -3),
                    style = "MiniTestPass"
                })
            end
        end

        -- Switch to the right
        table.insert(components, {
            value = "%=",
        })

        -- Filetype
        do
            table.insert(components, {
                value = vim.bo.filetype,
                style = "ClapMatches4"
            })
        end

        local active = tonumber(vim.g.actual_curwin) == vim.fn.win_getid()
        for i, c in ipairs(components) do
            if not active then
                c.style = "Comment"
            end

            if c.style then
                components[i] = string.format("%%$%s$%s%%$$", c.style, c.value)
            else
                components[i] = c.value
            end
        end

        table.insert(components, "")
        table.insert(components, 1, "")
        return table.concat(components, "  ")
    end
}
