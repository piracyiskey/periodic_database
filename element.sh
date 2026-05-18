#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ $# -eq 0 ]]; then
  echo "Please provide an element as an argument."
else
  INPUT=$1
  
  # Query to find element by atomic number, symbol, or name
  ELEMENT_QUERY="SELECT elements.atomic_number, elements.name, elements.symbol, types.type, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius FROM elements LEFT JOIN properties ON elements.atomic_number = properties.atomic_number LEFT JOIN types ON properties.type_id = types.type_id WHERE elements.atomic_number::text = '$INPUT' OR elements.symbol = '$INPUT' OR elements.name = '$INPUT';"
  
  RESULT=$($PSQL "$ELEMENT_QUERY")
  
  if [[ -z $RESULT ]]; then
    echo "I could not find that element in the database."
  else
    # Parse the result
    IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING <<< "$RESULT"
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  fi
fi

