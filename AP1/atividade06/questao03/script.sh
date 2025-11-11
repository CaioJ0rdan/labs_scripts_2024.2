#!/bin/bash
if [ $# -eq 0 ]
then
	echo Nenhum parametro foi passado
else
	PATH_DIR=$1
	for i in $(ls $PATH_DIR)
	do
		echo $(wc -l $PATH_DIR/$i | cut -d' ' -f1) $i >> TEMP.txt
	done 
	cat TEMP.txt | sort -n
	rm TEMP.txt
fi
