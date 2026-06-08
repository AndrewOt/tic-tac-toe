local engine = require("Engine")
local renderer = require("Renderer")

local continue = true;
local currentPlayer = 1; -- can be 1 or 2

-- This is the "game loop." It goes until we will it to stop by setting
-- continue to "false".
while continue do
    -- pass the engine module (which now exposes a1..c3) instead of engine.board
    print(renderer.showCurrentBoard(engine))
    print("P" .. currentPlayer .. " move: ")

    -- read the input the player gives, should be a valid coordinate
    -- on the board (a 1-3, b 1-3, or c 1-3)
    local move = io.read()

    -- determines if the game move was valid and made successfully.
    -- What should we do if someone wins?
    local isSuccess = engine.processMove(move, currentPlayer)
    if isSuccess then
        -- If the current player made the move, then we need to switch players
        if currentPlayer == 1 then
            currentPlayer = 2
        else
            currentPlayer = 1
        end
    else
        print("That spot is already taken or is not on the board! Please try again.")
    end
end
