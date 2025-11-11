#!/bin/bash

if [ $# -ne 2 ]; then
    echo "O número de parâmetros é diferente de 2"
    exit 1
else
    INTERVALO=$1
    PATH_DIR=$2

    # Arquivos temporários 
    TEMP1="TEMP1.txt"
    TEMP2="TEMP2.txt"

    # Inicializa TEMP2 
    ls -1 "$PATH_DIR" | sort > "$TEMP2"
    Q_LINHAS=$(wc -l < "$TEMP2")

    while true; do
        # Atualiza TEMP1 
        ls -1 "$PATH_DIR" | sort > "$TEMP1"
        sleep "$INTERVALO"

        # Conta as linhas nos arquivos TEMP1 e TEMP2
        VAR1=$(wc -l < "$TEMP1")
        VAR2=$(wc -l < "$TEMP2")

        if [ "$VAR1" -ne "$VAR2" ]; then
            if [ "$VAR1" -gt "$VAR2" ]; then
                DIFF=$((VAR1 - VAR2))
                ADICIONADOS=$(grep -Fxv -f "$TEMP2" "$TEMP1" | tr '\n' ',')
                echo "$(date +"[%d-%m-%Y %H:%M:%S]") Alteração! $Q_LINHAS->$(($Q_LINHAS + DIFF)) Adicionados: ${ADICIONADOS%,}" >> diretorioMonitorado
                Q_LINHAS=$((Q_LINHAS + DIFF))
            else
                DIFF=$((VAR2 - VAR1))
                REMOVIDOS=$(grep -Fxv -f "$TEMP1" "$TEMP2" | tr '\n' ',')
                echo "$(date +"[%d-%m-%Y %H:%M:%S]") Alteração! $Q_LINHAS->$(($Q_LINHAS - DIFF)) Removidos: ${REMOVIDOS%,}" >> diretorioMonitorado
                Q_LINHAS=$((Q_LINHAS - DIFF))
            fi
            # Atualiza TEMP2 
            cp "$TEMP1" "$TEMP2"
        fi
    done
fi
