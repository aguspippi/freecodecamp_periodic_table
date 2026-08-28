#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=periodic_table -t -c"

# get argument
if [[ $1 ]]
then
# if the argument is the atomic number
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    element=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE atomic_number=$1")
# if the argument is not the atomic number
  else
    element=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE symbol='$1' OR name='$1'")
# if the element is not in the database
  fi
  if [[ -z $element ]]
  then
    echo "I could not find that element in the database."
  else
# get properties
    echo "$element" | while read atomic_number BAR symbol BAR name BAR atomic_mass BAR melting_point_celsius BAR boiling_point_celsius BAR type
# return properties
    do
      echo "The element with atomic number $atomic_number is $name ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point_celsius celsius and a boiling point of $boiling_point_celsius celsius."
    done
  fi
# if no argument is given
else
  echo Please provide an element as an argument.
fi