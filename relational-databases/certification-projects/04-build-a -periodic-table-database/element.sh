#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo Please provide an element as an argument.
else

  PRINT_CORRECT_INPUT() {
    if [[ $ATOMIC_NUMBER ]]
    then
      echo "The element with atomic number $ATOMIC_NUMBER is $ELEMENT_NAME ($ELEMENT_SYMBOL). It's a $ELEMENT_TYPE, with a mass of $ELEMENT_MASS amu. $ELEMENT_NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
    else
      echo I could not find that element in the database.
    fi
  }

  if [[ $1 =~ [0-9] ]]
  then
    ATOMIC_NUMBER=$1
    ELEMENTS_QUERY=$($PSQL "SELECT symbol, name FROM elements WHERE atomic_number = $1")
    PROPERTIES_QUERY=$($PSQL "SELECT type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM properties INNER JOIN types USING (type_id) WHERE atomic_number = $1")

    echo "$ELEMENTS_QUERY|$PROPERTIES_QUERY" | while IFS="|" read ELEMENT_SYMBOL ELEMENT_NAME ELEMENT_TYPE ELEMENT_MASS MELTING BOILING
    do
      PRINT_CORRECT_INPUT
    done

  elif [[ $1 =~ ^[A-Za-z]{1,2}$ ]]
  then
    ELEMENT_SYMBOL=$1
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol = '$1'")
    NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number = $ATOMIC_NUMBER")
    PROPERTIES_QUERY=$($PSQL "SELECT type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM properties INNER JOIN types USING (type_id) WHERE atomic_number = $ATOMIC_NUMBER")
    
    echo "$ELEMENT_SYMBOL|$NAME|$PROPERTIES_QUERY" | while IFS="|" read ELEMENT_SYMBOL ELEMENT_NAME ELEMENT_TYPE ELEMENT_MASS MELTING BOILING
    do
      PRINT_CORRECT_INPUT
    done

  else
    ELEMENT_NAME=$1
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$1'")
    ELEMENT_SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $ATOMIC_NUMBER")
    PROPERTIES_QUERY=$($PSQL "SELECT type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM properties INNER JOIN types USING (type_id) WHERE atomic_number = $ATOMIC_NUMBER")
    
    echo $PROPERTIES_QUERY | while IFS="|" read ELEMENT_TYPE ELEMENT_MASS MELTING BOILING
    do
      PRINT_CORRECT_INPUT
    done
    
  fi
fi