#!/bin/bash

#Skirpt, kus esimene rida algab o tähega ning kahaneb senikaua kuni on ainult tärnid

echo -n "Sisesta ridade arv: "
read rida

for (( i = 1; i <= $rida; i++ ))
do
	reanumber=$(( $reanumber + 1))
	echo -n "$reanumber. "
	for (( o = 1; o <= $rida - $i; o++))
	do
		echo -n "o "
	done

	for (( j = 1; j <= $i; j++ ))
	do
		if [ $j -eq $i ]; then
			echo -n "* "
		else
			echo -n "* "
		fi
	done

	echo ""
done
