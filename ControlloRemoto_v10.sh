#!/bin/bash

RMT_FILE_ACCENDI="https://raw.githubusercontent.com/Tr0picalWomb4t/w4s-Repo/main/accendi"
RMT_FILE_SPEGNI="https://raw.githubusercontent.com/Tr0picalWomb4t/w4s-Repo/main/spegni"

PRIMO_GIRO=1

# --- Aggiungo controllo per ciclo continuo, esercizio B ---
while true
do

    if [ "$PRIMO_GIRO" -eq 0 ]; then
        if [ "$1" = "accendi" ]; then
            echo "Lampada ancora accesa"
            sleep 5
            continue
        elif [ "$1" = "spegni" ]; then
            echo "Lampada ancora spenta"
            sleep 5
            continue
        fi
    fi

    # ------------ Sctipt iniziale, esercizio A ------------
    if [ "$1" = "accendi" ]; then
        echo "Trovato file remoto: accendi"
        wget -q -O - "$RMT_FILE_ACCENDI" | bash
    elif [ "$1" = "spegni" ]; then
        echo "Trovato file remoto: spegni"
        wget -q -O - "$RMT_FILE_SPEGNI" | bash
    else
        echo "Uso: ./ControlloRemoto_v10.sh accendi|spegni"
        break
    fi
    # ------------------------------------------------------

    PRIMO_GIRO=0
    sleep 5

done
# ----------------------------------------------------------