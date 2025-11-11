#!/bin/bash
read -p "Digite: " FILE

cat $FILE | tr ' ' '\n' | tr ',.?!()' ' ' | tr -d ' ' | sort | uniq -c | sort | cut -c 7- > temp.txt

cat temp.txt | while read num word
do printf "%s: %d\n" $word $num | tr -d ' ' | sed 's/:/:\t/g'; done;

rm -r temp.txt

