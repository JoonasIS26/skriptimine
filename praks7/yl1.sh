#!/bin/bash

#Skript kirjtuab 5x5 ruudu. Iga rida on nummertatud.

rida = 1
for (( i = 1; i <= 5; i++ ))
do
	rida=$(( $rida + 1 ))
		echo -n "$rida. "
	for (( j = 1; j <= 5; j++ ))
	do
		echo -n "* "
	done
	echo ""
done
