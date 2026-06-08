local renderer = {}

local function interpolate(s, source)
    -- `source` can be the old `board` table or the `engine` module which exposes a1..c3
    return (s:gsub('($%b{})', function(w) return source[w:sub(3, -2)] or w end))
end

function renderer.showCurrentBoard(source)
    local boardString = [[
   |  1  |  2  |  3  |
----------------------
a  |  ${a1}  |  ${a2}  |  ${a3}  |
b  |  ${b1}  |  ${b2}  |  ${b3}  |
c  |  ${c1}  |  ${c2}  |  ${c3}  |
]]

    return interpolate(boardString, source)
end

return renderer
