#!/bin/bash

#Skript, mis lahendab ruutvõrrandi

if [ $# -ne 3 ]; then
	echo "Pead sisestama kolm kordajat!"
	exit 1
fi

A=$1
B=$2
C=$3

#Kontrollib, et sisestatud argumendid oleks arvud
for arg in "$A" "$B" "$C"; do
	if [ -z "$(echo "$arg + 0" | bc -l 2>/dev/null)" ]; then
		echo "$arg ei ole korrektne arv."
		exit 1
	fi
done

#Kontroll, et A ei oleks 0
on_null=$(echo  "$A == 0" | bc -l )
if [ $on_null -eq 1 ]; then
	echo "Kordaja ei tohi olla 0"
	exit 1
fi

#Diskriminandi arvutus D = B² - 4AC

D=$(echo "scale=10; ($B * $B) - (4 * $A * $C)" | bc -l )



if [ "$(echo "$D < 0" | bc -l)" -eq 1 ]; then
    echo "Reaalarvulised lahendid puuduvad (D < 0)."
elif [ "$(echo "$D == 0" | bc -l)" -eq 1 ]; then
    x=$(echo "scale=10; -($B) / (2 * $A)" | bc -l)
    printf "Üks reaalarvuline lahend: x = %.5f\n" "$x"
else
    x1=$(echo "scale=10; (-($B) + sqrt($D)) / (2 * $A)" | bc -l)
    x2=$(echo "scale=10; (-($B) - sqrt($D)) / (2 * $A)" | bc -l)
    printf "Kaks reaalarvulist lahendit:\n"
    printf "x1 = %.5f\n" "$x1"
    printf "x2 = %.5f\n" "$x2"
fi
