]#!/bin/bash

echo "1. Linhas com mensagens que não são do sshd"
echo "========================================================================================="
grep -v "sshd" auth.log
echo "========================================================================================="

echo "========================================================================================="
echo "2. Linhas indicando login de sucesso via sshd cujo nome do usuário começa com a letra 'j'"
grep "sshd.*Accepted.*for j" auth.log
echo "========================================================================================="

echo "========================================================================================="
echo "3. Linhas em que alguém tentou fazer login via root através do sshd"
grep "sshd.*Connection.*root" auth.log
echo "========================================================================================="


echo "========================================================================================="
echo "4. Linhas com logins de sucesso nos dias 11 ou 12 de Outubro"
grep -E "Oct (11|12).*sshd.*Accepted" auth.log
echo "========================================================================================="

