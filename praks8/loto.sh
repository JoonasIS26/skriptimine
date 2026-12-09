#!/bin/bash

#Skript, mis 5 erinevat pseudojuhuslikku arvu vahemikus 1-50. Lõpus küsitakse kas arvud kuvada terminalis või salvestada faili

#Ajutise faili loomine.
TEMP_FAIL=$(mktemp)
trap 'rm -f "$TEMP_FAIL"' EXIT

#5 juhuslikku arvu vahemikus 1–50
while [ "$(wc -l < "$TEMP_FAIL")" -lt 5 ]; do
    ARV=$(( RANDOM % 50 + 1 ))

    if ! grep -qx "$ARV" "$TEMP_FAIL"; then
        echo "$ARV" >> "$TEMP_FAIL"
    fi
done

#Väljund koos kuupäeva ja kellaajaga
AEG=$(date "+%Y-%m-%d %H:%M:%S")
NUMBRID=$(paste -sd " " "$TEMP_FAIL")
TULEMUS="Genereeritud arvud: $NUMBRID [$AEG]"

#Küsi väljundi sihtkohta
echo "Vali väljundi viis:"
echo "1) Kuva terminalis (stdout)"
echo "2) Salvesta faili"
read -rp "Sisesta valik (1 või 2): " VALIK

case "$VALIK" in
    1)
        echo "$TULEMUS"
        ;;
    2)
        read -rp "Sisesta faili nimi: " VALJUND_FAIL
        if [ -z "$VALJUND_FAIL" ]; then
		echo "Faili nimi ei saa olla tühi!"
		exit 1
	fi

        #'>>' lisab rea faili lõppu ilma varasemat sisu üle kirjutamata
        echo "$TULEMUS" >> "$VALJUND_FAIL"
        echo "Tulemus lisati faili '$VALJUND_FAIL'."
        ;;
    *)
        echo "Vigane valik! Vali 1 või 2!" >&2
        exit 1
        ;;
esac
