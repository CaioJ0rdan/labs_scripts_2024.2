#!/usr/bin/awk -f 


BEGIN {
	FILE="notas.txt"
	FS=":"
	SOMA=0
	print "Resultado da Turma"
	print "=========================="
	print "Aluno:Situação:Média"
}

NR == 1 {
	media = -1
}



NR > 1{
media = ($2 + $3 + $4)/3
soma+= media
}
media >= 7 {
	printf "%s:Aprovado:%.1f\n",$1, media 
}

media >= 4 && media < 7 {
        printf "%s:Final:%.1f\n",$1, media 
}

media <= 4 && media > -1 {
        printf "%s:Reprovado:%.1f\n",$1, media 
}




END {
soma /= NR
printf "Media Geral da Turma: %.1f\n", soma

}

