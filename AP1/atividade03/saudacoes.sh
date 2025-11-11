#!/bin/bash

texto="Olá $(whoami)\nHoje é dia $(date +%d),do mês $(date +%M) do ano de $(date +%Y) " 

echo -e $texto
echo -e $texto >> saudacao.log
