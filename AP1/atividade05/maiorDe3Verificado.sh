#!/bin/bash


#===============================================================
# Verificação de Quantidade de Parametros
if [ $# -ne 3 ]
then
	echo O numero de parametros é diferente de 3
else

#===============================================================
# Verificação de caractere numérico
	flagNaoNumerico=0

	if [[ $1 =~ ^-?[0-9]+$ ]]
	then
		num1=$1
	else
		echo O 1º parametro não é numérico
		flagNaoNumerico=1
	fi

	if [[ $2 =~ ^-?[0-9]+$ ]]
	then
		num2=$2
	else
		echo O 2º parametro não é numérico
		flagNaoNumerico=1
	fi

	if [[ $3 =~ ^-?[0-9]+$ ]]
	then
		num3=$3
	else
		echo O 3º parametro não é numérico
		flagNaoNumerico=1
	fi

#===============================================================
# Descobrindo o maior numéro e imprimindo ele
	if [ $flagNaoNumerico -eq 0 ]
	then
		maior=$1
		if [ $maior -lt $2 ]
		then
			maior=$2
		fi

		if [ $maior -lt $3 ]	
		then
			maior=$3
		fi
		echo o maior numero é $maior		
	fi
fi
