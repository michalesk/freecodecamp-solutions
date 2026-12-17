#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# generate a number to guess
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
#SECRET_NUMBER=1

# initial message
echo -e "Enter your username:"
read USERNAME

# check if username is in the database
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")

if [[ -z $USER_ID ]]
# if user is new
then
  ADD_USER=$($PSQL "INSERT INTO users(username) VALUES ('$USERNAME')")
  echo -e "Welcome, $USERNAME! It looks like this is your first time here."

# if user exists in the database
else
  GAMES_PLAYED=$($PSQL "SELECT COUNT(game_id) FROM games WHERE user_id = $USER_ID")
  BEST_GAME=$($PSQL "SELECT MIN(num_of_guesses) FROM games WHERE user_id = $USER_ID")

  echo -e "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo -e "Guess the secret number between 1 and 1000:"

GUESS_NUMBER=0
COUNTER=0

# guessing mechanism
while [[ $GUESS_NUMBER != $SECRET_NUMBER ]]
do
  read GUESS_NUMBER

  if [[ ! $GUESS_NUMBER =~ ^[0-9]+$ ]]
  then
    echo -e "That is not an integer, guess again:"

  else
  (( COUNTER++ ))

    if (( $GUESS_NUMBER > $SECRET_NUMBER ))
    then
      echo -e "It's lower than that, guess again:"
    fi

    if (( $GUESS_NUMBER < $SECRET_NUMBER ))
    then
      echo -e "It's higher than that, guess again:"
    fi
  fi
  
done

echo -e "You guessed it in $COUNTER tries. The secret number was $SECRET_NUMBER. Nice job!"

# add game details to the games table
USERNAME_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")
GAME_DETAILS=$($PSQL "INSERT INTO games(user_id, num_of_guesses) VALUES ($USERNAME_ID, $COUNTER)")