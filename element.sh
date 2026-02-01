PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"

if [[ $1 ]]
then
  if [[  $1 =~ ^[0-9]+$  ]]
  then
ATOMIC_NUM=$($PSQL "select atomic_number from elements where atomic_number=$1")
ATOMIC_NUMBER_F=$ATOMIC_NUM
SYMBOLE_NAME_FN=$(echo $($PSQL "select name from elements where atomic_number=$1") | sed -r 's/^ *| *$//g')
SYMBOLE_F=$(echo $($PSQL "select symbol from elements where atomic_number=$1") | sed -r 's/^ *| *$//g')
MASSE=$(echo $($PSQL "select atomic_mass from properties where atomic_number=$1") | sed -r 's/^ *| *$//g')
melting=$(echo $($PSQL "select melting_point_celsius from properties where atomic_number=$1") | sed -r 's/^ *| *$//g')
boiling=$(echo $($PSQL "select boiling_point_celsius from properties where atomic_number=$1") | sed -r 's/^ *| *$//g')
type=$(echo $($PSQL "select distinct(type) from types inner join properties on types.type_id=properties.type_id  where properties.atomic_number=$ATOMIC_NUMBER_F;") | sed -r 's/^ *| *$//g')
echo "The element with atomic number $1 is $SYMBOLE_NAME_FN ($SYMBOLE_F). It's a $type, with a mass of $MASSE amu. $SYMBOLE_NAME_FN has a melting point of $melting celsius and a boiling point of $boiling celsius."
else
#NOT NUMBER
SYMBOLE=$(echo $($PSQL "select symbol from elements where symbol='$1'") | sed -r 's/^ *| *$//g')
SYMBOLE_NAME=$(echo $($PSQL "select name from elements where name='$1'") | sed -r 's/^ *| *$//g')
      if [[ -z $SYMBOLE && -z $ATOMIC_NUM && -z $SYMBOLE_NAME ]]
      then echo I could not find that element in the database.
      #is a symbole
       elif [[ $SYMBOLE ]];
      then 
      ATOMIC_NUMBER_F=$(echo $($PSQL "select atomic_number from elements where symbol='$SYMBOLE'") | sed -r 's/^ *| *$//g')
      SYMBOLE_NAME_F=$(echo $($PSQL "select name from elements where symbol='$SYMBOLE'") | sed -r 's/^ *| *$//g')
      SYMBOLE_F=$SYMBOLE
      MASSE=$(echo $($PSQL "select atomic_mass from properties where atomic_number=$ATOMIC_NUMBER_F") | sed -r 's/^ *| *$//g')
      melting=$(echo $($PSQL "select melting_point_celsius from properties where atomic_number=$ATOMIC_NUMBER_F") | sed -r 's/^ *| *$//g')
      boiling=$(echo $($PSQL "select boiling_point_celsius from properties where atomic_number=$ATOMIC_NUMBER_F") | sed -r 's/^ *| *$//g')
      type=$(echo $($PSQL "select distinct(type) from types inner join properties on types.type_id=properties.type_id  where properties.atomic_number=$ATOMIC_NUMBER_F") | sed -r 's/^ *| *$//g')
echo "The element with atomic number $ATOMIC_NUMBER_F is $SYMBOLE_NAME_F ($SYMBOLE_F). It's a $type, with a mass of $MASSE amu. $SYMBOLE_NAME_F has a melting point of $melting celsius and a boiling point of $boiling celsius."

       #is a name
       elif [[ $SYMBOLE_NAME ]];
       then 
       ATOMIC_NUMBER_F=$(echo $($PSQL "select atomic_number from elements where name='$SYMBOLE_NAME'") | sed -r 's/^ *| *$//g')
       SYMBOLE_NAME_F=$SYMBOLE_NAME
       SYMBOLE_F=$(echo $($PSQL "select symbol from elements where name='$SYMBOLE_NAME'") | sed -r 's/^ *| *$//g')
       MASSE=$(echo $($PSQL "select atomic_mass from properties where atomic_number=$ATOMIC_NUMBER_F") | sed -r 's/^ *| *$//g')
        melting=$(echo $($PSQL "select melting_point_celsius from properties where atomic_number=$ATOMIC_NUMBER_F") | sed -r 's/^ *| *$//g')
      boiling=$(echo $($PSQL "select boiling_point_celsius from properties where atomic_number=$ATOMIC_NUMBER_F") | sed -r 's/^ *| *$//g')
      type=$(echo $($PSQL "select distinct(type) from types inner join properties on types.type_id=properties.type_id  where properties.atomic_number=$ATOMIC_NUMBER_F;") | sed -r 's/^ *| *$//g')
echo "The element with atomic number $ATOMIC_NUMBER_F is $SYMBOLE_NAME_F ($SYMBOLE_F). It's a $type, with a mass of $MASSE amu. $SYMBOLE_NAME_F has a melting point of $melting celsius and a boiling point of $boiling celsius."
       fi
  fi
else
echo Please provide an element as an argument.
fi