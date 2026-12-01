#!/bin/bash

#Skript küsib tärnide ja ridade kogust ning väljastab vastava kujundi.

echo -n "Sisesta ridade arv: "
read rida

echo -n "Siesta tärnide arv: "
read tarn


for  (( i = 1; i <= $rida; i++ ))
do
	reanumber=$(( $reanumber + 1 ))
		echo -n "$reanumber. "
	for (( j = 1; j <= $tarn; j++ ))
	do
		echo -n "* "
	done
	echo ""
done
