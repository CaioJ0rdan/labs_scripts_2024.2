#!/bin/bash



adicionar()
{
	echo $1 $2 >> hosts.db

}

remover()
{
	cat hosts.db | grep -v $1 > temp.txt
	cat temp.txt > hosts.db
	rm temp.txt
}

procurar()
{
	if [ $# -eq 2 ]
	then
		cat hosts.db | grep $1 | cut -f1 -d" "
	else
		cat hosts.db | grep $1 | cut -f2 -d" "
	fi
	

}

listar()
{
	cat hosts.db
}


HOST=""
IP=""


while getopts "a:i:d:r:l" OPTVAR
do
	if [ $OPTVAR == 'a' ]
	then
		HOST=$OPTARG
	elif [ $OPTVAR == 'i' ]
	then
		IP=$OPTARG
		adicionar $HOST $IP
		exit 0
	elif [ $OPTVAR == 'd' ]
	then
		remover $OPTARG
		exit 0
	elif [ $OPTVAR == 'r' ]
	then
		procurar $OPTARG a
		exit 0
	elif [ $OPTVAR == 'l' ]
	then
		listar
		exit 0
	fi

done
if [ $# -eq 1 ] && [ $1 != 'a' ] && [ $1 != 'i' ] && [ $1 != 'd' ] && [ $1 != 'r' ] && [ $1 != 'l' ]
then
	procurar $1
fi














