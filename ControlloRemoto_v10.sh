#!/bin/bash

RMT_FILE_ACCENDI="https://raw.githubusercontent.com/Tr0picalWomb4t/w4s-Repo/main/es08_ControlloRemoto/accendi"
RMT_FILE_SPEGNI="https://raw.githubusercontent.com/Tr0picalWomb4t/w4s-Repo/main/es08_ControlloRemoto/spegni"

LCL_FILE="comando_remoto.sh"

wget -q --spider "$RMT_FILE_ACCENDI"
if [ $? -eq 0 ]; then
    echo "Trovato file remoto: accendi"
    wget "$RMT_FILE_ACCENDI" -O "$LCL_FILE"
    bash "$LCL_FILE"
else
    wget -q --spider "$RMT_FILE_SPEGNI"
    if [ $? -eq 0 ]; then
        echo "Trovato file remoto: spegni"
        wget "$RMT_FILE_SPEGNI" -O "$LCL_FILE"
        bash "$LCL_FILE"
    else
        echo "Nessun comando remoto trovato"
    fi
fi