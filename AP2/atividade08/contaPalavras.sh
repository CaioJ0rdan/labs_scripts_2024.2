#!/bin/bash

# Leitura do arquivo 
read -p "Digite o nome do arquivo : " A

# Criação de arquivo cópia para proteger o original
> copy_of_file.txt

# Substituindo espaços em branco por quebra de linha
cat $A | tr ' ' '\n' > copy_of_file.txt

# Arquivo Temporário para tirar os pontos e virgulas
> temp.txt


# Esse for aq verifica cada linha e remove pontos e virgulas
cat copy_of_file.txt | while read b
do

echo $(echo  $b | sed 's/[.,]//g') >> temp.txt

done

# Fazendo o sort do resultado 
sort temp.txt  > copy_of_file.txt

# Printando a resposta desformatada no temp.txt
uniq -c copy_of_file.txt > temp.txt

# Zerando o arquivo para preenche-lo
> copy_of_file.txt

# Formatando linha po linha
cat temp.txt | while read c d 
do
printf "%s:\t%d\n" $d $c >> copy_of_file.txt

done

sort -k2,2n copy_of_file.txt


# Removendo o arquivo de copia e  temporario
rm copy_of_file.txt
rm temp.txt
