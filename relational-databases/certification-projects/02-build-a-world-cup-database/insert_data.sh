#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != year ]]
  then
    # get team_id
    TEAMS=("$WINNER" "$OPPONENT")

    #insert unique team names
    for team in "${TEAMS[@]}"
    do
      # get team_id
      TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$team'")

      # insert team name if not found
      if [[ -z $TEAM_ID ]]
      then
        INSERT_TEAM=$($PSQL "INSERT INTO teams(name) VALUES ('$team')")
      fi
    done

    # get winner_id
    WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER'")

    # get opponent_id
    OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT'")
    
    # get game_id
    GAME_ID=$($PSQL "SELECT game_id FROM games WHERE (year, round, winner_id, opponent_id, winner_goals, opponent_goals) = ($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)")

    # insert games info
    if [[ -z $GAME_ID ]]
    then
      INSERT_GAME=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)")
    fi
  fi  
done