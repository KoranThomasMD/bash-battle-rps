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
# Generate a random number from 1 to 3
computer_number=$((RANDOM % 3 + 1))

# Assign the computer's choice
case "$computer_number" in
    1)
        computer="Rock"
        ;;
    2)
        computer="Paper"
        ;;
    3)
        computer="Scissors"
        ;;
esac

echo "Computer chose: $computer"
# Determine who wins the round
echo ""

if [ "$player" = "$computer" ]; then
    echo "It's a tie! Great minds think alike."

elif [ "$player" = "Rock" ] && [ "$computer" = "Scissors" ]; then
    echo "Rock crushes Scissors!"
    echo "You win!"

elif [ "$player" = "Paper" ] && [ "$computer" = "Rock" ]; then
    echo "Paper covers Rock!"
    echo "You win!"

elif [ "$player" = "Scissors" ] && [ "$computer" = "Paper" ]; then
    echo "Scissors cuts Paper!"
    echo "You win!"

else
    echo "The computer wins!"
    echo "Better luck next time!"
fi
