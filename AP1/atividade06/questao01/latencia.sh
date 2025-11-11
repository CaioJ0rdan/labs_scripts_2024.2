#!/bin/bash
j=1
ENDERECOS=$1
for i in $(cat enderecos_ip.txt)
do
	touch temp$j.txt
	ping -c 3 $i | grep 'time=' | cut -d ' ' -f 7 | cut -d '=' -f 2 >> temp$j.txt
	((j++))

done

for i in $(seq 1 3)
do 

	echo "$(sed -n "${i}p" enderecos_ip.txt) $(echo "scale=2;$(paste -sd+ temp$i.txt | bc) / 10" | bc)" ms >> TEMP.txt

done

cat TEMP.txt | sort -k2,2n 
 

rm TEMP.txt
rm temp*
