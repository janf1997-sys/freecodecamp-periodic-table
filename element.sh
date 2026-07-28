#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
if [[ -z "$1" ]]
then 
  echo "Please provide an element as an argument."
  exit
fi

ELEMENT_SELECTED=$1

INPUT=$($PSQL "SELECT p.atomic_number, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius, e.symbol, e.name FROM properties p JOIN elements e USING(atomic_number) JOIN types t USING(type_id)
WHERE p.atomic_number::text = '$ELEMENT_SELECTED'
OR e.symbol LIKE '$ELEMENT_SELECTED'
OR e.name LIKE '$ELEMENT_SELECTED'")
if [[ -z "$INPUT" ]]
then
  echo "I could not find that element in the database."
else
  while IFS="|" read ATOMIC_NUMBER TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT SYMBOL NAME
  do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    done <<< "$INPUT"
fi 
