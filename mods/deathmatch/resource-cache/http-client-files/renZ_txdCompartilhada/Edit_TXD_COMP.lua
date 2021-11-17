--[[
 /$$$$$$$$/$$   /$$/$$$$$$$      /$$$$$$  /$$$$$$ /$$      /$$/$$$$$$$      /$$$$$$  /$$$$$$ /$$            /$$$$$$     /$$$$$$ 
|__  $$__| $$  / $| $$__  $$    /$$__  $$/$$__  $| $$$    /$$| $$__  $$    /$$__  $$/$$__  $| $$           /$$__  $$   /$$$_  $$
   | $$  |  $$/ $$| $$  \ $$   | $$  \__| $$  \ $| $$$$  /$$$| $$  \ $$   | $$  \ $| $$  \__| $$          |__/  \ $$  | $$$$\ $$
   | $$   \  $$$$/| $$  | $$   | $$     | $$  | $| $$ $$/$$ $| $$$$$$$/   | $$$$$$$| $$     | $$            /$$$$$$/  | $$ $$ $$
   | $$    >$$  $$| $$  | $$   | $$     | $$  | $| $$  $$$| $| $$____/    | $$__  $| $$     | $$           /$$____/   | $$\ $$$$
   | $$   /$$/\  $| $$  | $$   | $$    $| $$  | $| $$\  $ | $| $$         | $$  | $| $$    $| $$          | $$        | $$ \ $$$
   | $$  | $$  \ $| $$$$$$$/   |  $$$$$$|  $$$$$$| $$ \/  | $| $$         | $$  | $|  $$$$$$| $$$$$$$$    | $$$$$$$$/$|  $$$$$$/
   |__/  |__/  |__|_______/     \______/ \______/|__/     |__|__/         |__/  |__/\______/|________/    |________|__/\______/ 
]]
--------------------------------------- CONFIGS SCRIPT--------------------------------------------
--!_SKINS_VTR_!--
--__Para_Mudar_a_Skin_de_sua_VTR_Basta_dar_/skin espaço eo nome da divisão_ Exemplo: /skin BAEP__--

--!_NOME_NA_TXD_!--
--__Para_caso_queira_alterar_o_veiculo_--
Txd_Name_Cor = "FT-LukasR"
Id_VTR = 596

-- [VTR]GIROFLEX
--!_TECLA PARA ALTERAR A LIGAÇÃO DO GIROFLEX = EM BREVE!_!--
car_lights_table = {

[Id_VTR] = {["mode"]="lamp", 

[1]={["pos"]={-0.60,-0.08, 0.96}, ["color"]={255,0,0}, ["size"]=0.18, ["phase"]=3.0}, 
[2]={["pos"]={0.55, -0.10, 0.96}, ["color"]={255,0,0}, ["size"]=0.18, ["phase"]=3.0},
[3]={["pos"]={-0.00, 0.15, 0.96}, ["color"]={255,0,0}, ["size"]=0.18, ["phase"]=0.0}, 
[4]={["pos"]={0.00, 0.15, 0.96}, ["color"]={255,0,0}, ["size"]=0.18, ["phase"]=0.0},
[5]={["pos"]={-0.4, 0.04, 0.96}, ["color"]={255,0,0}, ["size"]=0.18, ["phase"]=6.0}, 
[6]={["pos"]={0.4, 0.04, 0.96}, ["color"]={255,0,0}, ["size"]=0.18, ["phase"]=6.0},
[7]={["pos"]={-0.2,0.15, 0.96}, ["color"]={255,0,0}, ["size"]=0.18, ["phase"]=9.0}, 
[8]={["pos"]={0.2, 0.15, 0.96}, ["color"]={255,0,0}, ["size"]=0.18, ["phase"]=9.0},

 },
}
--!_FINAL_GIROFLEX_!--

--!_Mostrador de FPS_!--
Fps27 = true -- Coloque "true" para ativar ou "false" para desativar 

Horizontal = 400 --Posição Horizontal do Contador de Fps
Vertical = 25  --Posição Vertical do Contador de Fps

--!_Hand_da_VTR_!--
Hand27 = true -- Coloque "true" para ativar ou "false" para desativar 
Velocidade_maxima = 230
Aceleracao = 18
Forca_do_Freio = 19
Multiplicador_de_dano = 0.25

--!_Recarregar_ACL_!--
--__Basta dar /aclrefresh__--

--!_MARKERS_DE_SPAWN_!-- X, Y e Z é a Posição do Marker !
markersCreate = { 
    {city = "BAEP", x = 1319.3631591797, y = -1389.2938232422, z = 13.548363685608-1, style = "cylinder", font = 1.5, r = 0, g = 0, b = 255, opaccity = 160}, -- ONDE O MARKER SERA CRIADO
	{city = "BOMB", x = 1315.6557617188, y = -1389.5218505859, z = 13.528169631958-1, style = "cylinder", font = 1.5, r = 0, g = 0, b = 255, opaccity = 160}, -- ONDE O MARKER SERA CRIADO
	--{city = "BOPE", x = -2416.1064453125, y = -596.29028320312, z = 132.7109375-1, style = "cylinder", font = 1.5, r = 0, g = 0, b = 255, opaccity = 160}, -- ONDE O MARKER SERA CRIADO
}


--!_MARKERS_DE_DESTROY_!-- X, Y e Z é a Posição do Marker !
markersDestroy = { 
    {city = "BAEP", x = 1308.6011962891, y = -1389.3129882812, z = 13.500730514526-1, style = "cylinder", font = 2.0, r = 255, g = 0, b = 0, opaccity = 160}, -- ONDE O MARKER SERA CRIADO
	{city = "BOMB", x = 1303.2047119141, y = -1389.4741210938, z = 13.474254608154-1, style = "cylinder", font = 2.0, r = 255, g = 0, b = 0, opaccity = 160}, -- ONDE O MARKER SERA CRIADO
	--{city = "BOMB", x = -2425.0703125, y = -594.3193359375, z = 132.31938171387-1, style = "cylinder", font = 2.0, r = 255, g = 0, b = 0, opaccity = 160}, -- ONDE O MARKER SERA CRIADO
}

--!_VTRS_ACL_E_PNG!--
--!_Lembre-se que você pode alterar o nome no aclGroup para o que você quiser e_!--
--!_também pode mudar as pinturas png para as que desejar_!--
vtrs = {
    ["baep"] = {aclGroup = "BAEP", skinName = "BAEP"},
	["bomb"] = {aclGroup = "BOMB", skinName = "BOMB"},
	["bope"] = {aclGroup = "BOPE", skinName = "BOPE"},
	["coe"] = {aclGroup = "COE", skinName = "COE"},
	["core"] = {aclGroup = "CORE", skinName = "CORE"},
	["eb"] = {aclGroup = "EB", skinName = "EB"},
	["fn"] = {aclGroup = "FN", skinName = "FN"},
	["ft"] = {aclGroup = "FT", skinName = "FT"},
	["gati"] = {aclGroup = "GATI", skinName = "GATI"},
	["goe"] = {aclGroup = "GOE", skinName = "GOE"},
	["marinha"] = {aclGroup = "MARINHA", skinName = "MARINHA"},
	["pcerj"] = {aclGroup = "PCERJ", skinName = "PCERJ"},
	["pcesp"] = {aclGroup = "PCESP", skinName = "PCESP"},
	["pf"] = {aclGroup = "PF", skinName = "PF"},
	["doritos"] = {aclGroup = "DORITOS", skinName = "DORITOS"},
	["pmce"] = {aclGroup = "PMCE", skinName = "PMCE"},
	["pmerj"] = {aclGroup = "PMERJ", skinName = "PMERJ"},
	["pmesc"] = {aclGroup = "PMESC", skinName = "PMESC"},
	["pmesp"] = {aclGroup = "PMESP", skinName = "PMESP"},
	["pmgo"] = {aclGroup = "PMGO", skinName = "PMGO"},
	["pmmg"] = {aclGroup = "PMMG", skinName = "PMMG"},
	["pmmg3"] = {aclGroup = "PMMG3", skinName = "PMMG3"},
	["prf"] = {aclGroup = "PRF", skinName = "PRF"},
	["raio"] = {aclGroup = "RAIO", skinName = "RAIO"},
	["fbi"] = {aclGroup = "FBI", skinName = "FBI"},
    ["romu"] = {aclGroup = "ROMU", skinName = "ROMU"},
    ["rone"] = {aclGroup = "RONE", skinName = "RONE"},
    ["rota"] = {aclGroup = "ROTA", skinName = "ROTA"},
    ["rotam"] = {aclGroup = "ROTAM", skinName = "ROTAM"},
    ["swat"] = {aclGroup = "SWAT", skinName = "SWAT"},
	["tor"] = {aclGroup = "TOR", skinName = "TOR"},
} 

--------------------------------------- FINAL CONFIGS SCRIPT --------------------------------------------