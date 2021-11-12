--[[

     ██╗   ██╗ █████╗ ███╗   ███╗███╗   ███╗██╗   ██╗
	 ╚██╗ ██╔╝██╔══██╗████╗ ████║████╗ ████║╚██╗ ██╔╝
	  ╚████╔╝ ███████║██╔████╔██║██╔████╔██║ ╚████╔╝
	   ╚██╔╝  ██╔══██║██║╚██╔╝██║██║╚██╔╝██║  ╚██╔╝
		██║   ██║  ██║██║ ╚═╝ ██║██║ ╚═╝ ██║   ██║███████╗
		╚═╝   ╚═╝  ╚═╝╚═╝     ╚═╝╚═╝     ╚═╝   ╚═╝╚══════╝

				» CopyRight © 2020
			» Script feito por » Yammy_#9999
]]--

--[[
	Configurações Gerais
--]]

LICENSE = "HX4wMdzuSFMUTBWt"
PREFERENCE = "qualidade" -- || Aqui você irá colocar se quer "qualidade" ou "desempenho", caso não coloque nada automaticamente ele vira qualidade.

Config = {
	BIND = "L", -- || Aqui você irá colocar a letra para Bloquear / Desbloquear o veículos.
	SELL = "sell", -- || Aqui você irá colocar o comando para transferir o veículo para outro player (PS: AQUI ELE APENAS TRANSFERE, NÃO RETIRA DINHEIRO NEM NADA!)
	ADMINS = {acl = "Admin", cmd = "conce", scmd = "stock"}, -- || Aqui você irá colocar o Comando para os STAFFS poderem alterar o ESTOQUE dos veículos, Exemplo: {acl = "Nome da ACL", cmd = "Comando principal (/conce), scmd = "Sub Comando (/conce stock)}.

	CONF = {
		--Conce LS
		{blip = 55, x = 1935.5721435547, y = -2086.2856445312, z = 13.571837425232, interior = 0, dimension = 0},
		{blip = 55, x =2132.0014648438, y = -1150.6641845703, z = 24.13459777832, interior = 0, dimension = 0},
		{blip = 55, x =539.05670166016, y = -1292.9598388672, z = 17.2421875, interior = 0, dimension = 0},
		--Conce LV
		{blip = 55, x =2201.451171875, y = 1393.6356201172, z = 10.8203125, interior = 0, dimension = 0},
		{blip = 55, x =1947.5614013672, y = 2067.8518066406, z = 10.8203125, interior = 0, dimension = 0},
		-- Conce SF

		{blip = 55, x =-1950.9525146484, y = 299.9753112793, z = 35.46875, interior = 0, dimension = 0},

	},

	GARAGEM = {
		{blip = 53, x = 1794.064, y = -1796.169, z = 14.398, interior = 0, dimension = 0}, -- || Aqui você irá colocar o local que irá ficar o marker para entrar na concessionária, Exemplo: {blip = Número do BLIP, x = Posição X do Mapa, y = Posição Y do Mapa, z = Posição Z do Mapa, interior = Número do Interior (Se não estiver dentro de nenhum interior, o número é 0), dimension = Número da Dimensão (Se não estiver dentro de nenhum interior, o número é 0)}.
		{blip = 53, x = 556.08587646484, y = -1277.4067382813, z = 18.028237609863, interior = 0, dimension = 0}, -- || Aqui você irá colocar o local que irá ficar o marker para entrar na concessionária, Exemplo: {blip = Número do BLIP, x = Posição X do Mapa, y = Posição Y do Mapa, z = Posição Z do Mapa, interior = Número do Interior (Se não estiver dentro de nenhum interior, o número é 0), dimension = Número da Dimensão (Se não estiver dentro de nenhum interior, o número é 0)}.
		{blip = 53, x = 990.02520751953, y = -916.41986083984, z = 42.8796875, interior = 0, dimension = 0}, -- || Aqui você irá colocar o local que irá ficar o marker para entrar na concessionária, Exemplo: {blip = Número do BLIP, x = Posição X do Mapa, y = Posição Y do Mapa, z = Posição Z do Mapa, interior = Número do Interior (Se não estiver dentro de nenhum interior, o número é 0), dimension = Número da Dimensão (Se não estiver dentro de nenhum interior, o número é 0)}.
		{blip = 53, x = 2128.5288085938, y = -1135.3513183594, z = 26.398888397217, interior = 0, dimension = 0},
		{blip = 53, x = 333.5100402832, y = -1799.7340087891, z = 5.4574578094482, interior = 0, dimension = 0},
		{blip = 53, x = 2490.0549316406, y = -1948.4544677734, z = 14.269148635864, interior = 0, dimension = 0},
		{blip = 53, x = 1858.8474121094, y = 1165.4085693359, z = 11.637714195251, interior = 0, dimension = 0},
		{blip = 53, x = 2175.9221191406, y = 1867.2983398438, z = 11.6203125, interior = 0, dimension = 0},
		{blip = 53, x = 1610.4440917969, y = 2232.2775878906, z = 11.6203125, interior = 0, dimension = 0},
		{blip = 53, x = 163.43550109863, y = 1186.4639892578, z = 15.5578125, interior = 0, dimension = 0},
		{blip = 53, x = -2076.7900390625, y = -93.93408203125, z = 35.8640625, interior = 0, dimension = 0},
		{blip = 53, x = -1652.1632080078, y = 1298.9593505859, z = 7.8390625, interior = 0, dimension = 0},
	},

	VEICULOS = {
		CARROS = {
			{model = 400, nome = "Rand Rover Velar", valor = 290000}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 401, nome = "Chevette", valor = 7500},
			{model = 402, nome = "Mustang GT", valor = 320000},
			{model = 405, nome = "Ford Fusion", valor = 46000},
			{model = 410, nome = "Fiat Punto", valor = 35000},
			{model = 415, nome = "Nissan GTR", valor = 650000},
			{model = 422, nome = "Saveiro", valor = 58900},
			{model = 439, nome = "Citroen C3", valor = 45200},
			{model = 451, nome = "Ferrari", valor = 900000},
			{model = 458, nome = "Ford F150", valor = 186500},
			{model = 467, nome = "Citroen C250", valor = 82000},
			{model = 470, nome = "Hummer", valor = 368000},
			{model = 479, nome = "S10", valor = 125000},
			{model = 492, nome = "Pollo", valor = 37000},
			{model = 529, nome = "Lamborghini Urus", valor = 850000},
			{model = 540, nome = "Gol Bola", valor = 15600},
			{model = 545, nome = "Fusca", valor = 5100},
			{model = 546, nome = "Cadillac", valor = 86000},
			{model = 550, nome = "Celta", valor = 8250},
			{model = 551, nome = "HB20", valor = 49999},
			{model = 560, nome = "BMW M3", valor = 185000},
			{model = 561, nome = "Dacia Duster", valor = 51000},
			{model = 566, nome = "Opala", valor = 9000},
			{model = 575, nome = "BMW Z4", valor = 238000},
			{model = 580, nome = "Porsche Coyote", valor = 211000},
			{model = 600, nome = "Saveiro Cross", valor = 62000},
		},

		MOTOS = {
			{model = 581, nome = "Honda Hornet", valor = 33900}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 468, nome = "Honda XRT 300", valor = 19000}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 522, nome = "Honda CG 500", valor = 28900}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 461, nome = "Yamaha XJ 6", valor = 36800}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 521, nome = "BMW S1000RR", valor = 95000},
			{model = 462, nome = "Shineray Mobilete 50c", valor = 3700},
			{model = 586, nome = "Triumph Tiger 800", valor = 74000},
		},

		CAMINHOES = {
			{model = 514, nome = "DESATIVADO", valor = 99999999999}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 455, nome = "DESATIVADO", valor = 99999999999}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 515, nome = "DESATIVADO", valor = 99999999999}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 403, nome = "DESATIVADO", valor = 99999999999}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
		},

		BARCOS = {
			{model = 454, nome = "DESATIVADO", valor = 99999999999}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 493, nome = "DESATIVADO", valor = 99999999999}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 453, nome = "DESATIVADO", valor = 99999999999}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
			{model = 473, nome = "DESATIVADO", valor = 99999999999}, -- || Aqui você irá colocar o veículo que vai estar na loja, Exemplo: {ID do Carro, "Nome do Veículo", valor do veículo}.
		},
	},
}

--[[
	-	Site de Referências:

	-   https://wiki.multitheftauto.com/wiki/Radar_Blips  || Site com os nomes de todos BLIPS do MTA.
	-	https://wiki.multitheftauto.com/wiki/Dimension    || Site explicando como funciona os interiores do MTA.
	-  	https://wiki.multitheftauto.com/wiki/Interior_IDs || Site com os números e nomes de todos os INTERIORES do MTA.
--]]