#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

target=$(( RANDOM % 1000 + 1 ))

COUNTER=0

notdone="true"



  echo "Enter your username:"
  read USERNAME

  HASPLAYED="$($PSQL "SELECT username FROM users WHERE username = '$USERNAME'")"

  if [[ -z $HASPLAYED ]]
  then

    echo "Welcome, $USERNAME! It looks like this is your first time here."
    INSERTINGUSER="$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")"
    
    
  
  else

    GAMESPLAYED="$($PSQL "SELECT games_played FROM users WHERE username = '$USERNAME'")"
    BESTGAME="$($PSQL "SELECT best_game FROM users WHERE username = '$USERNAME'")"

    echo "Welcome back, $USERNAME! You have played $GAMESPLAYED games, and your best game took $BESTGAME guesses."
    
  fi

  echo "Guess the secret number between 1 and 1000:"
  



while [[ $notdone == "true" ]]
do

  read USERSNUMBER


  

  if [[ ! $USERSNUMBER  =~ ^[0-9]+$ ]]
  then

    echo "That is not an integer, guess again:"
    

  elif [[ $USERSNUMBER -gt $target ]]
  then
  (( COUNTER++ ))

  echo "It's lower than that, guess again:"

  elif [[ $USERSNUMBER -lt $target ]]
  then
  (( COUNTER++ ))

  echo "It's higher than that, guess again:"

  else 

  (( COUNTER++ ))
  # But update what? games_played? best_game? or both? Whats the logic behind best_game comparison so it outputs the best game?

  UPDATEGAMESPLAYED="$($PSQL "UPDATE users SET games_played = games_played + 1 WHERE username = '$USERNAME'")"
  BESTGAME="$($PSQL "SELECT best_game FROM users WHERE username = '$USERNAME'")"

  if [[ -z $BESTGAME ]]
  then

    # Its theirs first game ever
    ADDBESTGAME="$($PSQL "UPDATE users SET best_game = $COUNTER WHERE username = '$USERNAME'")"

  else 

    # They played before, compare this one to previous to check if they did better 


    if [[ $COUNTER -lt $BESTGAME ]]
    then

      BETTERGAME="$($PSQL "UPDATE users SET best_game = $COUNTER WHERE username = '$USERNAME'")"

    fi

    

  fi



  echo "You guessed it in $COUNTER tries. The secret number was $target. Nice job!"
  notdone="false"

  fi

  


done