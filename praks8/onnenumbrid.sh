#!/bin/bash

#Skript, mis leiab kõik õnnenumbrid vahemikus 1000-9999 (Näiteks, arv 3589, 3+5+8+9=25, 25 = 2+5 = 7) Ehk õnnenumber peab võrduma 7


for (( arv = 1000; arv <= 9999; arv++ )); do
	ajutinearv=$arv

	while [ $ajutinearv -gt 9 ]; do
		summa=0
		while [ $ajutinearv -gt 0 ]; do
			viimanenum=$(( ajutinearv % 10 ))
			summa=$(( summa + viimanenum ))
			ajutinearv=$(( ajutinearv / 10 ))
		done
		ajutinearv=$summa
	done

	if [ $ajutinearv -eq 7 ]; then
		echo $arv
	fi
done
