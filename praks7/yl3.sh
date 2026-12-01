#!/bin/bash

#Skript väljastab ruudu tärnidest. Esimese ja viimase rea vahel olevates ridades on väljastatud ainult esimene ja viimane tärn.

echo -n "Sisesta ridade arv: "
read reade_kogus

echo -n "Siesta tärnide arv reas: "
read tarn


for (( i = 1; i <= $reade_kogus; i++ ))
do
	reanumber=$(( $reanumber + 1 ))
	echo -n "$reanumber. "
	rida=""
	for (( j = 1; j <= $tarn; j++ ))
	do
		if [[ $i -eq 1 || $i -eq $reade_kogus || $j -eq 1 || $j -eq $tarn ]]
		then
			rida+="* "
		else
			rida+="  "
		fi
	done
	echo "$rida"
done
