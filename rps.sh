#!/bin/bash

# Bash Battle: Rock, Paper, Scissors
# Created by Koran Thomas
# Starting scores
player_score=0
computer_score=0
# Get the current date
game_date=$(date "+%B %d, %Y")

# Welcome the player
echo "================================"
echo "          BASH BATTLE!"
echo "================================"
echo "Welcome to Rock, Paper, Scissors!"
echo "Can you beat the computer?"
echo "Game date: $game_date"
echo ""
# Keep playing until the player quits
while true; do
# Display the game menu
echo "Choose your weapon!"
echo "1) Rock"
echo "2) Paper"
echo "3) Scissors"
echo "Q) Quit"
echo ""

# Get the player's choice
read -r -p "Your choice: " player || break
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
        break
        ;;
    *)
        echo "Invalid choice. Please try again."
        echo ""
        continue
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
    player_score=$((player_score + 1))

elif [ "$player" = "Paper" ] && [ "$computer" = "Rock" ]; then
    echo "Paper covers Rock!"
    echo "You win!"
    player_score=$((player_score + 1))

elif [ "$player" = "Scissors" ] && [ "$computer" = "Paper" ]; then
    echo "Scissors cuts Paper!"
    echo "You win!"
    player_score=$((player_score + 1))

else
    echo "The computer wins!"
    echo "Better luck next time!"
    computer_score=$((computer_score + 1))
fi
# Display the current score
echo ""
echo "----------------------------"
echo "Score:"
echo "You: $player_score"
echo "Computer: $computer_score"
echo "----------------------------"
echo ""

done

# Display the final score
echo ""
echo "================================"
echo "          FINAL SCORE"
echo "================================"
echo "You: $player_score"
echo "Computer: $computer_score"

if [ "$player_score" -gt "$computer_score" ]; then
    echo "Congratulations! You won the battle!"
elif [ "$computer_score" -gt "$player_score" ]; then
    echo "The computer won the battle!"
else
    echo "The battle ended in a tie!"
fi

echo "Thanks for playing Bash Battle!"
