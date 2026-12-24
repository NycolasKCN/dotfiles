#!/usr/bin/env bash
# Testa os layouts do NotificationCard (ações, colapso do body e urgência).
# Obs: com -A o notify-send fica esperando uma resposta, por isso o "&".
 
LONG="Este é um texto longo para testar o colapso do body. Ele precisa ocupar bem mais do que quatro linhas no card para que o fade apareça e o ícone de expandir fique visível. Clique no chevron para ver o restante da notificação, e clique de novo para recolher."
 
# Sem ações / sem body
notify-send "Só título"
sleep 0.3
notify-send "Sem ações" "Body curto, sem botões e sem chevron"
sleep 0.3
 
# Quantidade de ações: 1 (linha cheia), 2 (lado a lado), 3 (última linha cheia), 4 (2x2), 5 (última linha cheia)
notify-send "1 ação" "Botão ocupa a linha inteira" -A "a=Abrir" &
sleep 0.3
notify-send "2 ações" "Dois botões lado a lado" -A "a=Responder" -A "b=Dispensar" &
sleep 0.3
notify-send "3 ações" "Dois em cima, um preenchendo a linha de baixo" -A "a=Abrir" -A "b=Adiar" -A "c=Dispensar" &
sleep 0.3
notify-send "4 ações" "Grid 2x2" -A "a=Abrir" -A "b=Responder" -A "c=Adiar" -A "d=Dispensar" &
sleep 0.3
notify-send "5 ações" "Duas linhas de dois e a última cheia" -A "a=Abrir" -A "b=Responder" -A "c=Adiar" -A "d=Arquivar" -A "e=Dispensar" &
sleep 0.3
 
# Body longo (colapso + fade), com e sem ações
notify-send "Body longo" "$LONG"
sleep 0.3
notify-send "Body longo + 3 ações" "$LONG" -A "a=Abrir" -A "b=Adiar" -A "c=Dispensar" &
sleep 0.3
 
# Urgência crítica (cor de erro) com ações e texto de botão comprido
notify-send -u critical "Crítica + 2 ações" "Cor de destaque de erro" -A "a=Texto de botão bem comprido para testar o elide" -A "b=Ok" &
 
wait
 
