 local messages = {
	"Não deixe veiculos soltos pelo servidor!",
  "Painel de Interação (F5)!",
	"Pegue um Emprego na 'Agencia de Empregos' ",
	"Para remover as Armas (/rv)",
	"Servidor de Treino do Exército Brasileiro - BGR",
	"Ip do servidor: mtasa://135.148.6.199:29123",
    "Precisa de Ajuda? Entre em contato no discord com os instrutores",
    "Utilize o Bate-Papo por voz pressionando 'Z'.",
    "Use sempre o nick de Patrulha no servidor de treino. EX: EB|00-A|PATENTE.Nick",


}

local prefix = "#034209 Treino ExBR  #FFFFFF➤ #FFFFFF"
local interval = 1

function outputRandomMessage()
	local msg = messages[math.random(#messages)]
	outputChatBox( prefix .. msg, root, 3, 169, 244, true )
end
setTimer ( outputRandomMessage, interval * 120 * 1000, 0 )