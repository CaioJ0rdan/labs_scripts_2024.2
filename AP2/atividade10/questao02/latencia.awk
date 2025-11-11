#!/usr/bin/awk -f

BEGIN {
    Q_PINGS = 3                  # Quantidade de pings a ser executada
    TEMP = "temp.txt"            # Arquivo temporário para o resultado do ping
    TEMP_RESULT = "temp_result.txt"  # Arquivo para armazenar os resultados finais
}

{
    # Comando do ping
    ENDERECO = $1
    system("ping -c " Q_PINGS " " ENDERECO " | grep 'time=' | cut -d' ' -f 7 | cut -d'=' -f 2 > " TEMP)

    # Calcular a média do tempo de resposta
    SOMA = 0
    PING_COUNT = 0
    while ((getline linha < TEMP) > 0) {
        SOMA += linha
        PING_COUNT++
    }
    close(TEMP)

    if (PING_COUNT > 0) {
        MEDIA = SOMA / PING_COUNT
        printf "%s %.2f ms\n", ENDERECO, MEDIA >> TEMP_RESULT
    } else {
        printf "%s Não_respondeu\n", ENDERECO >> TEMP_RESULT
    }
}

END {
	# Printando Saída 
    system("sort -k 2 -n " TEMP_RESULT)
    
	# Remover arquivos temporários
    system("rm -f " TEMP)
	system("rm -f " TEMP_RESULT)
}
