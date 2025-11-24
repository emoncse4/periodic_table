#!/bin/bash

# Set up PostgreSQL command
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check if argument was provided
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

ELEMENT=$1

# Determine if input is a number or text
if [[ $ELEMENT =~ ^[0-9]+$ ]]
then
  # Input is atomic number
  QUERY_RESULT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t ON p.type_id = t.type_id WHERE e.atomic_number=$ELEMENT;")
else
  # Input is symbol or name
  QUERY_RESULT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t ON p.type_id = t.type_id WHERE e.symbol='$ELEMENT' OR e.name='$ELEMENT';")
fi

# Check if element exists
if [[ -z $QUERY_RESULT ]]
then
  echo "I could not find that element in the database."
  exit
fi

# Parse query result
IFS='|' read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING <<< "$QUERY_RESULT"

# Output element information
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
