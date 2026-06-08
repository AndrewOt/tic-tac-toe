local engine = {}
-- Board represented as 9 explicit variables instead of a table
-- Letters are rows, numbers are columns
-- For example:
--   | 1  |  2  |  3  |
-- a |    |     |  O  |
-- b |    |  X  |     |
-- c |    |     |     |
engine.a1 = "-"
engine.a2 = "-"
engine.a3 = "-"

engine.b1 = "-"
engine.b2 = "-"
engine.b3 = "-"

engine.c1 = "-"
engine.c2 = "-"
engine.c3 = "-"

-- This makes sure that the move is on the board.
-- Simple implementation for learners: no tables, no regex.
-- A valid move is exactly two characters: row (a, b, or c) and column (1, 2, or 3).
local function isValidMove(move)
    -- Make sure we have a string
    if type(move) ~= "string" then
        return false
    end

    -- The move should be exactly 2 characters like "a1"
    if #move ~= 2 then
        return false
    end

    -- Get the two characters
    local row = move:sub(1, 1)
    local col = move:sub(2, 2)

    -- Accept uppercase or lowercase letters
    row = row:lower()

    if not (row == "a" or row == "b" or row == "c") then
        return false
    end

    -- Check column is 1, 2, or 3
    if not (col == "1" or col == "2" or col == "3") then
        return false
    end

    return true
end

-- Helpers to get/set the named squares since we no longer use a board table
local function getSquare(move)
    if move == "a1" then
        return engine.a1
    elseif move == "a2" then
        return engine.a2
    elseif move == "a3" then
        return engine.a3
    elseif move == "b1" then
        return engine.b1
    elseif move == "b2" then
        return engine.b2
    elseif move == "b3" then
        return engine.b3
    elseif move == "c1" then
        return engine.c1
    elseif move == "c2" then
        return engine.c2
    elseif move == "c3" then
        return engine.c3
    end

    return nil
end

local function setSquare(move, value)
    if move == "a1" then
        engine.a1 = value
    elseif move == "a2" then
        engine.a2 = value
    elseif move == "a3" then
        engine.a3 = value
    elseif move == "b1" then
        engine.b1 = value
    elseif move == "b2" then
        engine.b2 = value
    elseif move == "b3" then
        engine.b3 = value
    elseif move == "c1" then
        engine.c1 = value
    elseif move == "c2" then
        engine.c2 = value
    elseif move == "c3" then
        engine.c3 = value
    end
end

-- This makes sure that the spot that the player picked
-- doesn't already have a piece on it. If it's free, we
-- place the correct piece for the player on it.
function engine.processMove(move, player)
    if not isValidMove(move) then
        return false
    end

    if getSquare(move) == "-" then
        if player == 1 then
            setSquare(move, "X")
        else
            setSquare(move, "O")
        end

        return true
    else
        return false
    end
end

return engine
