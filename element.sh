#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

MAIN_FUNC(){
  echo "Please provide an element as an argument."
}
if [[ -z $1 ]]
then
    MAIN_FUNC
else
    if [[ $1 =~ ^[0-9]+$ ]]; then
      SELECTOR='atomic_number'
    elif [[ $1 =~ ^[A-Z][a-z]?$ ]]; then
      SELECTOR='symbol'
    elif [[ $1 =~ ^[A-Z][a-z]+$ ]]; then
      SELECTOR='name'
    fi
    if [[ $SELECTOR =~ ^[0-9]+$ ]]
    then
        RESPONSE=$($PSQL "SELECT elements.atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements LEFT JOIN properties ON elements.atomic_number = properties.atomic_number  LEFT JOIN types ON properties.type_id = types.type_id WHERE elements.$SELECTOR=$1;")
    else
        RESPONSE=$($PSQL "SELECT elements.atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements LEFT JOIN properties ON elements.atomic_number = properties.atomic_number  LEFT JOIN types ON properties.type_id = types.type_id WHERE elements.$SELECTOR='$1';")
    fi
    if [[ -z $RESPONSE ]]
    then
        echo "I could not find that element in the database."
    else
        IFS="|" read -r ATOMIC_NUMBER SYMBOL NAME MASS MELTING BOILING TYPE <<< "$RESPONSE"
    
        echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
    fi
fi  


