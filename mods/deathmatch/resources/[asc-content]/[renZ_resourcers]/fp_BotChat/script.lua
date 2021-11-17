 local messages = {
	"Quer Adquirir uma Corp/Gang? Entre no Nosso dc (/dc)!",
  	"Precisa de Ajuda? Entre em contato no Discord na Sala Suporte (/dc)!",
	"Pegue um Emprego na 'Agencia de Empregos' ",
	"Quer Ser VIP? discord e escolha seu vip la - (/dc)!",
	"Precisa de ajuda? Não fique floodando no chat Nos chame no Discord/dc",
	"Para a sua alegria usamos Discord , atendendo a todos.",
    "Precisa de Ajuda? Entre em contato no discord",
    "A 'Agencia de Emprego' se Localiza no blip de 'caveira' no mapa!",
    "Pegue seu celular pressionando 'F1'.",
    "Utilize o Bate-Papo por voz pressionando 'Z'.",
    "Compre comida no blip de Hamburguer",


}

local prefix = "#4169E1  Ascent Roleplay  #FFFFFF➤ #FFFFFF"
local interval = 1

function outputRandomMessage()
	local msg = messages[math.random(#messages)]
	outputChatBox( prefix .. msg, root, 3, 169, 244, true )
end
setTimer ( outputRandomMessage, interval * 60 * 1000, 0 )