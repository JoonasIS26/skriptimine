#!/bin/bash

#Skript kirjtuab 5x5 ruudu. Iga rida on nummertatud.


for (( i = 1; i <= 5; i++ ))
do
	reanumber=$(( $rida + 1 ))
		echo -n "$rida. "
	for (( j = 1; j <= 5; j++ ))
	do
		echo -n "* "
	done
	echo ""
done
