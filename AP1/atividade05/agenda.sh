#!/bin/bash

#===============================================================
# Comando Adicionar e Teste de existeência do arquivo agenda.db
if [ $1 = "adicionar" ]
then
    if [ -e "agenda.db" ]
    then 
        :
    else
        echo Arquivo Criado !
    fi
    echo $2 : $3 >> agenda.db
    echo Usuário $2 adicionado
#===============================================================
# Comando Remover
elif [ $1 = "remover" ]
then
    if [ -e "agenda.db" ]
    then
    # Verifica se o e-mail existe no arquivo
        if ! grep -q "$2" "agenda.db"
        then
            echo "O e-mail $2 não foi encontrado no arquivo."
            exit 1
        fi
        grep -v "$2" "agenda.db" > temp_agenda && mv temp_agenda "agenda.db"
	rm temp_agenda        
        if [ -s agenda.db ]
        then 
            rm agenda.db  
        fi
    else
        echo A lista está vazia
    fi
#================================================================
# Comando Listar     
elif [ $1 = "listar" ]
then
    if [ -e "agenda.db" ]
    then
        cat agenda.db
    else
        echo Agenda Vazia !!!
    fi
#===============================================================
# Caso o usuário digite um comando inexistente
else
    echo Comando Não Reconhecido !
fi
