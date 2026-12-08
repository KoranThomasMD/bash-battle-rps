#!/bin/bash

# Bash Battle: Rock, Paper, Scissors
# Created by Koran Thomas

# Welcome the player
echo "================================"
echo "          BASH BATTLE!"
echo "================================"
echo "Welcome to Rock, Paper, Scissors!"
echo "Can you beat the computer?"
echo ""

# Display the game menu
echo "Choose your weapon!"
echo "1) Rock"
echo "2) Paper"
echo "3) Scissors"
echo "Q) Quit"
echo ""

# Get the player's choice
read -p "Your choice: " player

# Check the player's choice
case "$player" in
    1)
        player="Rock"
        ;;
    2)
        player="Paper"
        ;;
    3)
        player="Scissors"
        ;;
    q|Q)
        echo "Thanks for playing!"
        exit 0
        ;;
    *)
        echo "Invalid choice. Please try again."
        exit 0
        ;;
esac

echo "You chose: $player"
