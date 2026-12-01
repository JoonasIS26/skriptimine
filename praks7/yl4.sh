#!/bin/bash

#Skript, kus esimesel real on üks tärn ning tärnide kogus kasvab ridade arvu suurusega.

echo -n "Sisesta ridade arv: "
read rida

for (( i = 1; i <= $rida; i++ ))
do
	reanumber=$(( $reanumber + 1))
	echo -n "$reanumber. "
	for (( j = 1; j <= $i; j++))
	do
		echo -n "* "
	done
	echo ""
done
