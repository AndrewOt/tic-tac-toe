local renderer = {}

local function interpolate(s, board)
    return (s:gsub('($%b{})', function(w) return board[w:sub(3, -2)] or w end))
end

function renderer.showCurrentBoard(board)
    local boardString = [[
   |  1  |  2  |  3  |
----------------------
a  |  ${a1}  |  ${a2}  |  ${a3}  |
b  |  ${b1}  |  ${b2}  |  ${b3}  |
c  |  ${c1}  |  ${c2}  |  ${c3}  |
]]

    return interpolate(boardString, board)
end

return renderer
