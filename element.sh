#!/bin/bash

# verify argument
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# base sql
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
BASE_QUERY="SELECT atomic_number, symbol, name, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id)"

# function
if [[ $1 =~ ^[0-9]+$ ]]
then
  RESULT=$($PSQL "$BASE_QUERY WHERE atomic_number=$1")

elif [[ ${#1} -le 2 ]]
then
  RESULT=$($PSQL "$BASE_QUERY WHERE symbol='$1'")

else
  RESULT=$($PSQL "$BASE_QUERY WHERE name='$1'")

fi

# verify result
if [[ -z $RESULT ]]
then
  echo "I could not find that element in the database."
  exit
fi

# message
IFS="|" read ATOMIC_NUMBER SYMBOL NAME TYPE MASS MP BP <<< "$RESULT"
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MP celsius and a boiling point of $BP celsius."