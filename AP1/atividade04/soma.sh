#!/bin/bash

# Criando arquivo para adicioanr os números
touch numeros.txt

# Comando para pegar os valores dos produtos
# ignorando a primeira linha com o texto "Valor"
# e armazenando no arquivo numeros.txt
tail -n +2 compras.txt | cut  -f2 -d',' >  numeros.txt

# Substituindo as quebras de linha  por " + "
sed -i ':a;N;$!ba;s/\n/ + /g' numeros.txt

# Fazendo a soma e printando na tela 
echo O valor da soma é : $(cat numeros.txt | bc) 


# Apagando o arquivo numeros.txt
rm numeros.txt 


