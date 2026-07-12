--- @diagnostic disable
local api    = vim.api
local cmd    = vim.cmd
local fn     = vim.fn
local keymap = vim.keymap
local split  = vim.split

local g      = vim.g
--- @diagnostic enable

--- The defend text plugin defend.nvim
--- Can use global options
--- vim.g.defend_nvim_default_keymap = true
--- default value is true
--- @class Defend
local defend = {}

--- Register defend key for example defend.registerDefend("(", "(", ")")
--- @param key   string - Enter defend text key
--- @param left  string - Defend left text
--- @param right string - Defend right text
function defend.registerDefend(key, left, right)
    keymap.set("x", key, function()
        cmd('normal! "xy')

        local s = fn.getpos("'<")
        local e = fn.getpos("'>")

        local text = fn.getreg("x")
        local lines = split(left .. text .. right, "\n")

        api.nvim_buf_set_text(
            0,
            s[2] - 1,
            s[3] - 1,
            e[2] - 1,
            e[3],
            lines
        )

        e[3] = e[3] + #left + #right

        fn.setpos("'<", s)
        fn.setpos("'>", e)
        cmd("normal! gv")
    end)
end

--- Register default defend keys
--- default keys (, {, [, ', ",`
--- if vim.g.defend_nvim_default_keymap is true, auto call
function defend.registerDefaultKeys()
    defend.registerDefend("(", "(", ")")
    defend.registerDefend("{", "{", "}")
    defend.registerDefend("[", "[", "]")
    defend.registerDefend("'", "'", "'")
    defend.registerDefend('"', '"', '"')
    defend.registerDefend("`", "`", "`")
end

if g.defend_nvim_default_keymap == nil then
    g.defend_nvim_default_keymap = true
end

if g.defend_nvim_default_keymap then
    defend.registerDefaultKeys()
end

return defend
