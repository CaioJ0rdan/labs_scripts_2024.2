#!/bin/bash


if [ "$EUID" -ne 0 ]; then
  echo "Este script precisa ser executado como superusuário (root)." >&2
  exit 1
fi


mostrar_menu()
{
    echo "---------------MENU---------------"
    echo "Digite o numero referenta a opcao que deseja : "
    echo 1. Tempo ligado 
    echo 2. Últimas Mensagens do Kernel 
    echo 3. Memória Virtual 
    echo 4. Uso da CPU por núcleo 
    echo 5. Uso da CPU por processos 
    echo 6. Uso da Memória Física 
    echo 7.Sair
}

press_enter()
{
    read ALGO
    clear
}


while true
do
    mostrar_menu
    read ENTRADA
    clear

    if [ $ENTRADA -eq 1 ]
    then
        uptime
        press_enter
    fi
    if [ $ENTRADA -eq 2 ]
    then
        dmesg | tail -n 10
        press_enter
    fi
    if [ $ENTRADA -eq 3 ]
    then
        vmstat 1 10
        press_enter
    fi
    if [ $ENTRADA -eq 4 ]
    then
        mpstat -P ALL 1 5
        press_enter
    fi
    if [ $ENTRADA -eq 5 ]
    then
        pidstat 1 5
        press_enter
    fi
    if [ $ENTRADA -eq 6 ]
    then
        free -m
        press_enter
    fi
    if [ $ENTRADA -eq 7 ]
    then
        exit 0
        press_enter
    fi
done
