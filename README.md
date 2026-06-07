# Tic-Tac-Toe

This is a simple tic-tac-toe game written in lua. You play it by running it on the command line (CLI) like this:
`lua TicTacToe.lua`

Each player can type in a coordinate on the board (like a1 for the upper left square). After the first player places a piece on the board, the second player can enter a move. The board will print again after each move.

## Challenge

There are some problems with this game though. First of all it doesn't detect if someone wins! So the game will let the players continue playing until the board is filled up. In fact, it doesn't even know that the board is filled up and keeps letting players input coordinates on the board, but they can't do anything because the board is full!

Here is a list of the known issues in order of difficulty (maybe you'll find some more you can add to this list):
1. There is no way to quit the game. We should allow the player to type "exit" and the game quits.
2. The players aren't allowed to type in their names. We should allow that before we start the game loop.
3. The game doesn't know when the board is full ("cat game," a tie). So the players can keep entering board positions but keep getting an error message telling them they can't play in that spot. We probably print a message that tells the players the game was a cat game and offer to restart the game.
4. The game doesn't know when one of the players wins. We should print a message that tells the players who won and offer to restart the game.
5. The command line looks boring. Can we make it look nicer with some colors? (Note: The easy way to do this is to setup [LuaRocks](https://luarocks.org/) and use some 3rd party packages, though with enough googling or asking AI, you might be able to do this on your own).
6. The game works great if you have a friend, but what if a player wants to play and doesn't have a friend to play with them. Can you add the ability for the player to play against the computer?
7. The command line is nice, but can you create a new renderer that displays a UI window where the user can click on the board squares to place a piece (you will need to setup LuaRocks and install a package)

### What are your ideas?

You should make this game into your own! Do you have a vision for what you want it to be? Should you allow a player to undo their move? Can you make the board look better? Do you want to make the board bigger? Maybe they have to get 5 in-a-row instead of just 3. Feel free to explore and make it yours!
