#!/bin/bash

RMT_FILE_ACCENDI="https://raw.githubusercontent.com/Tr0picalWomb4t/w4s-Repo/main/accendi"
RMT_FILE_SPEGNI="https://raw.githubusercontent.com/Tr0picalWomb4t/w4s-Repo/main/spegni"

if [ "$1" = "accendi" ]; then
    echo "Trovato file remoto: accendi"
    wget -q -O - "$RMT_FILE_ACCENDI" | bash
elif [ "$1" = "spegni" ]; then
    echo "Trovato file remoto: spegni"
    wget -q -O - "$RMT_FILE_SPEGNI" | bash
else
    echo "Uso: ./ControlloRemoto_v10.sh accendi|spegni"
fi