#!/bin/bash

# Criando arquivo temporario
touch temp.txt

# Ignorando a primeira linha e fazendo a ordenação e alocando para o temporario
cat compras.txt | tail -n +2 | sort -t',' -k2 >> temp.txt

# Printando a loja da ultima linha 
echo A loja mais cara é a :$(tail -n -1 temp.txt | cut -d',' -f3) 


# Apagando temporario
rm temp.txt

