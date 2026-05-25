#!/bin/bash

RMT_FILE_ACCENDI="https://raw.githubusercontent.com/Tr0picalWomb4t/w4s-Repo/main/accendi"
RMT_FILE_SPEGNI="https://raw.githubusercontent.com/Tr0picalWomb4t/w4s-Repo/main/spegni"

LCL_FILE_ACCENDI="accendi"
LCL_FILE_SPEGNI="spegni"

controlla_connessione() {
    wget -q --spider http://google.com
    if [ $? -eq 0 ]; then
        echo "Connessione a Internet attiva"
        return 0
    else
        echo "Errore: connessione a Internet assente"
        return 1
    fi
}

scarica_file_remoti() {
    if [ "$1" = "accendi" ]; then
        wget -q "$RMT_FILE_ACCENDI" -O "$LCL_FILE_ACCENDI"
    elif [ "$1" = "spegni" ]; then
        wget -q "$RMT_FILE_SPEGNI" -O "$LCL_FILE_SPEGNI"
    else
        echo "Uso: ./ControlloRemoto_v10.sh accendi|spegni"
        return 1
    fi
}

esegui_comandi_remoti() {
    if [ "$1" = "accendi" ]; then
        if [ -f "$LCL_FILE_ACCENDI" ]; then
            echo "Eseguo comando remoto: accendi"
            bash "$LCL_FILE_ACCENDI"
        fi
    elif [ "$1" = "spegni" ]; then
        if [ -f "$LCL_FILE_SPEGNI" ]; then
            echo "Eseguo comando remoto: spegni"
            bash "$LCL_FILE_SPEGNI"
        fi
    else
        echo "Uso: ./ControlloRemoto_v10.sh accendi|spegni"
        return 1
    fi
}

main() {
    controlla_connessione
    if [ $? -ne 0 ]; then
        return
    fi

    scarica_file_remoti "$1"
    if [ $? -ne 0 ]; then
        return
    fi

    esegui_comandi_remoti "$1"
}

main "$1"