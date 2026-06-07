local engine = {}
-- this is our board representation. Letters are rows,
-- numbers are columns
-- For example:
--   | 1  |  2  |  3  |
-- a |    |     |  O  |
-- b |    |  X  |     |
-- c |    |     |     |
engine.board = {
    a1 = "-",
    a2 = "-",
    a3 = "-",

    b1 = "-",
    b2 = "-",
    b3 = "-",

    c1 = "-",
    c2 = "-",
    c3 = "-",
}

-- This makes sure that the move is on the board.
local function isValidMove(move)
    local validMoves = {
        "a1", "a2", "a3",
        "b1", "b2", "b3",
        "c1", "c2", "c3"
    }

    for i = 1, #validMoves do
        if validMoves[i] == move then
            do
                return true;
            end
        end
    end

    return false
end

-- This makes sure that the spot that the player picked
-- doesn't already have a piece on it. If it's free, we
-- place the correct piece for the player on it.
--
-- Currently the engine isn't very good. Can you make it
-- smart enough to recognize when someone has achieved 3
-- in a row, stop the game, and print a message to the console?
function engine.processMove(move, player)
    if not isValidMove(move) then
        return false
    end

    if engine.board[move] == "-"
    then
        if player == 1 then
            engine.board[move] = "X"
        else
            engine.board[move] = "O"
        end

        return true
    else
        return false
    end
end

return engine
