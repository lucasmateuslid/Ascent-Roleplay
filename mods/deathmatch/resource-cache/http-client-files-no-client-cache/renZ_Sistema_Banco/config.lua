--[[
         ██████╗  █████╗ ███╗   ██╗ █████╗ ███╗   ██╗    ██████╗ ██████╗  █████╗
        ██╔════╝ ██╔══██╗████╗  ██║██╔══██╗████╗  ██║    ╚════██╗╚════██╗██╔══██╗
        ██║  ███╗███████║██╔██╗ ██║███████║██╔██╗ ██║     █████╔╝ █████╔╝╚██████║
        ██║   ██║██╔══██║██║╚██╗██║██╔══██║██║╚██╗██║    ██╔═══╝ ██╔═══╝  ╚═══██║
        ╚██████╔╝██║  ██║██║ ╚████║██║  ██║██║ ╚████║    ███████╗███████╗ █████╔╝
         ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝╚═╝  ╚═══╝    ╚══════╝╚══════╝ ╚════╝
 Banking System 2.0 - Data de criação: 12/10/2021 - Não venda mods dropados é falta de dignidade.

                               By Ganan229 & Yammy_
                              Discord: Ganan229#0833
              Download de mais mods como este: https://discord.gg/GW3D73EKeQ

]]


Config = {
	URL = " https://discord.com/api/webhooks/910261490181873744/QDrUMUHVdSQ8BiG6FolH05C6kDsfiRl1wmnGW58ojVvCEvLUGp0-dhVmVBVD0eG7aWqs ",  -- || Coloque aqui a URL de seu WEBHOOKS do discord
	TEMPO = 6, -- || Aqui você irá colocar o tempo de cooldown para realizar outra transação bancária (tempo em segundos).
	AMOUNT = 10500, -- || Aqui você irá colocar a quantia de dinheiro inicial que o jogador terá (Quantia de dinheiro no banco para players novos).

	MULTAR = {
		ACL = "Policial", -- || Aqui você irá colocar a ACL para o Policial.
		COMANDO = "multar", -- || Aqui você irá colocar o comando para o policial executar.
	},

	ATMs = {
		{obj = 2942, blip = 52, x = 1147.77173, y = -1415.47229, z = 13.67204, rx = -0, ry = 0, rz = 180, i = 0, d = 0}, -- || Aqui você irá colocar as informações e a posição do ATM.
	    {obj = 2942, blip = 52, x = 1551.34412, y = -1669.74878, z = 13.56067, rx = -0, ry = 0, rz = 268.19705200195, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = 1928.60315, y = -1779.62854, z = 13.54688, rx = -0, ry = 0, rz = 90, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = 2249.63867, y = -1666.89160, z = 15.47656, rx = -0, ry = 0, rz = 165, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = 2116.72021, y = -1122.44800, z = 25.27451, rx = -0, ry = 0, rz = 90, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = 1304.62842, y = -900.04053, z = 39.57812, rx = -0, ry = 0, rz = 90, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = 462.18109, y = -1606.72229, z = 25.64468, rx = -0, ry = 0, rz = 180, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = -2170.26782, y = -2424.15918, z = 30.62500, rx = -0, ry = 0, rz = 50, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = -2511.87622, y = 0.06860, z =  25.61719, rx = -0, ry = 0, rz = 0, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = -2673.93506, y = 615.51678, z =  14.45455, rx = -0, ry = 0, rz = 0, i = 0, d = 0},
	    {obj = 2942, blip = 52, x = -1981.50549, y = 883.22778, z =  45.20312, rx = -0, ry = 0, rz = -90, i = 0, d = 0},
		}
}

--[[

	|| - UTILITÁRIOS - ||

	[
		BLIP: https://wiki.multitheftauto.com/wiki/Radar_Blips || Página da MTA WIKI mostrando todos os IDs de BLIPs utilizados no MTA.
		OBJECT: https://forum.mtasa.com/topic/20311-object-id-for-atm || Postagem do fórum criado em 2009, com 3 IDs de ATMs (Caixa Eletrônico).
	]

	Como usar as funções exportadas:

	|| - SERVER-SIDE - ||

	[
		[
			TYPEs: dinheiro & multa
			RETURNs: {
				getBankMoney: Retorna a quantidade de dinheiro/multas que o player possui! Modo de uso: exports["[YM]Bank"]:getBankMoney(source, "dinheiro" OU "multa")

				addBankMoney: Retorna uma adição de dinheiro/multa para o player! Modo de uso: exports["[YM]Bank"]:addBankMoney(source, "dinheiro" OU "multa", 1000)
				removeBankMoney: Retorna uma remoção de dinheiro/multa do player! Modo de uso: exports["[YM]Bank"]:removeBankMoney(source, "dinheiro" OU "multa", 1000)

				addBankExtract: Retorna uma adição de extrato no banco do player! Modo de uso: exports["[YM]Bank"]:addBankExtract(source, "O(A) PlayerName multou você por dirigir embreagado.")
			}
		]

		exports["[YM]Bank"]:getBankMoney(source, type) || Ver dinheiro na conta do player.
		exports["[YM]Bank"]:addBankExtract(source, mensagem) || Adicionar extrato no banco do player.
		exports["[YM]Bank"]:addBankMoney(source, type, quantia) || (Type: dinheiro ou multa) Adicionar dinheiro na conta do player.
		exports["[YM]Bank"]:removeBankMoney(source, type, quantia) || (Type: dinheiro ou multa) Remover dinheiro na conta do player.
	]

	|| - CLIENT-SIDE - ||

	[
	 	Como utilizar o elementData para HUDs, TABs, entre outros:

		[
			TYPEs: PENALLY (multa) & AMOUNT (dinheiro)
			RETURNs: {
				local dados = getElementData(localPlayer, "Yammy.bankDados"): Retorna uma tabela com dois valores, sendo eles: PENALLY (multa) & AMOUNT (dinheiro)! Essa tabela irá ser retornada dessa forma: {PENALLY = 0 (multas armazenadas no banco), AMOUNT = 0 (dinheiro guardado no banco)}.

				(dados["AMOUNT"] or 0): Retorna o valor de dinheiro que o player tem contido no banco! Caso o elementData não exista ou ele não tenha nada dentro do banco ele retornará 0.
				(dados["PENALLY"] or 0): Retorna o valor de multas que o player tem contido no banco! Caso o elementData não exista ou ele não tenha nada dentro do banco ele retornará 0.
			}
		]

		Como utilizar em sua HUD ou qualquer outra coisa (APENAS ILUSTRATIVO!):

		addEventHandler("onClientRender", root,
			function()
				local dados = getElementData(localPlayer, "Yammy.bankDados")
				dxDrawText((dados["PENALLY"] or "0"), ......)
				dxDrawText((dados["AMOUNT"] or "0"), ......)
			end
		)
	]
--]]