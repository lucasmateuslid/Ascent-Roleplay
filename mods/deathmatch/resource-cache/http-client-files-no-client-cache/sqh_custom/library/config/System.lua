license = {
    ["Email"] = "temquequebrar@gmail.com",
    ["Key"] = "SQUASH-1234-5678",
}

--[[
	--Caso você tenha dúvidas de como usar qualquer função exportável, nos avise!
	exports['sqh_custom']:createChest(accountPlayer, posX, posY, posZ) -- (accountPlayer: tipo da conta que está salvando na DB, posição do marker X, Y e Z)
	exports['sqh_custom']:newClotheChest(accountPlayer, bodyPart, clotheType, clotheTexture, clotheName)  -- (accountPlayer: tipo da conta que está salvando na DB, parte do corpo, textura, nome da roupa)
	exports['sqh_custom']:takeClotheChest(accountPlayer, clotheName) -- (accountPlayer: tipo da conta que está salvando na DB, nome da roupa)
	exports['sqh_custom']:haveChest(element) -- (element é player) verificar se o player tem um baú
	exports['sqh_custom']:isClotheChest(accountPlayer, clotheType, clotheTexture) -- (accountPlayer: tipo da conta que está salvando na DB, nome da roupa)


	exports['sqh_custom']:changeToneElement(element, gender, toneColor) (elemento player, gênero (male ou female), skintone (whi, pak, chi, bla, ara, lat))
	exports['sqh_custom']:loadClothesPlayer(element, forPlayer) -- element é player, forPlayer é pra quem a roupa carrega
	exports['sqh_custom']:loadClothePlayer(element, bodyPart, clotheTexture) -- element é player, clotheTexture não é obrigatorio (clotheTexture só no caso se o bodypart for faceshared))
	exports['sqh_custom']:changeClothesElement(element, gender, bodypart, clotheType, clotheTexture, typeModel, multiples, skinReceive) -- element é player, multiples só se for pelos no corpo, skinReceive só se for usar pra corp, typeModel será sempre "default" ou "corp"
 	exports['sqh_custom']:isClothePlaced(element, clotheType, clotheTexture) -- element é player, clotheTexture não é obrigatorio (clotheTexture só no caso se quiser que a busca seja mais especifica))

	exports['sqh_custom']:takeClothesCorp(element) -- Retira roupas de corp e volta para as normais

	exports['sqh_custom']:returnGender(element) -- Retorna o gênero do jogador

]]

clothesDatabase = {['torso'] = {0, 0}, 	['legs'] = {0, '1.sha256'}, ['feet'] = {0, 0}, ['head'] = {0, 0}, ['facehead'] = {0, 0}, ['multiples_parts'] = {0, 0, {}}, ['extra1'] = {0, 0}, ['extra2'] = {0, 0}, ['extra3'] = {0, 0}, ['extra4'] = {0, 0}, ['extra5'] = {0, 0}, ['extra6'] = {0, 0}, ['extra7'] = {0, 0}, ['extra8'] = {0, 0}, ['extra9'] = {0, 0},}
faceDatabase = {['blush'] = {0}, ['beards'] = {0}, ['body_hair'] = {0}, ['eyebrown'] = {0}, ['eyes'] = {0}, ['eyes_makeup'] = {0}, ['hair_overlaid'] = {0}, ['lips'] = {0}, ['makeup'] = {0}}
clothesChest = {['torso'] = {0, 0, ''}, ['legs'] = {0, 0, ''}, ['feet'] = {0, 0, ''}, ['head'] = {0, 0, ''}, ['extra1'] = {0, 0, ''}, ['extra2'] = {0, 0, ''}, ['extra3'] = {0, 0, ''}, ['extra4'] = {0, 0, ''}, ['extra5'] = {0, 0, ''}, ['extra6'] = {0, 0, ''}, ['extra7'] = {0, 0, ''}, ['extra8'] = {0, 0, ''}, ['extra9'] = {0, 0, ''},}
tattosDatabase = {['head_face_neck'] = {0, {}}, ['head_face_top'] = {0, {}}, ['torso_chest_top'] ={0, {}}, ['torso_arm_hands'] = {0, {}}, ['torso_arm_top'] = {0, {}}, ['torso_arm_middle'] = {0, {}}, ['torso_arm_bottom'] = {0, {}}, ['torso_arm_complete'] = {0, {}}, ['torso_chest_top_left'] = {0, {}}, ['torso_chest_top_right'] = {0, {}}, ['torso_chest_bottom'] = {0, {}}, ['torso_chest_bottom_left'] = {0, {}}, ['torso_chest_bottom_right'] = {0, {}}, ['torso_chest_complete'] = {0, {}}, ['torso_back_top'] = {0, {}}, ['torso_back_bottom'] = {0, {}}, ['torso_back_complete'] = {0, {}}, ['legs_top'] = {0, {}}, ['legs_bottom'] = {0, {}}, ['feet_complete'] = {0, {}}, ['head_neck'] = {0, {}},['head_face_left'] = {0, {}}, ['head_face_right'] = {0, {}}}

connect = {
	database = 'sqlite',
	sqlitefile = 'assets/database/database.db', --[[ Arquivo SQLITE (ignore caso o tipo seja mysql) ]]
}

messagesConfig = {
	['notifyServer'] = function(source, message, type) -- Coloque aqui a função de infobox do seu servidor  Coloque o exports do lado client!
		exports["s_infobox"]:addInsInfobox(source, message, type)
	end, 
	['notifyClient'] = function(message, type) -- Coloque aqui a função de infobox do seu servidor / Coloque o exports do lado server!
		exports["s_infobox"]:addIncInfobox(message, type)
	end,
}

Models = { 
	{id = 1, encodeOnResourceStart = false, archives = {txd = 'assets/loader/Male.txd', dff = 'assets/loader/Male.dff', txd_locked = 'assets/loader/MaleTXD', dff_locked = 'assets/loader/MaleDFF'}},
	{id = 2, encodeOnResourceStart = false, archives = {txd = 'assets/loader/Female.txd', dff = 'assets/loader/Female.dff', txd_locked = 'assets/loader/FemaleTXD', dff_locked = 'assets/loader/FemaleDFF'}},
}

system = {
	aclChest = '', --[[ACl que será necessária para criar um Guarda Roupas]]
	save_system = true, --[[Caso seja true, sempre que o jogador morrer ele irá voltar com as roupas novamente]]
	openPanelLogin = true, --[[ Caso seja true, assim que o jogador se logar em uma conta do jogo o painel se abrirá, caso queira que apareça somente com o exports deixe false]]
	['accounts'] = {
		--[[ Como devemos salvar a conta do jogador? ]]
		accountype = 'Account', --[[ 'Account' ou 'ElementData' ou 'Function'  ]]
		idelementdata = 'ID', --[[ elementData de ID. Caso use a conta do jogo, basta ignorar. ]]
		externalfunction = function(player)
			if (player) then
				
			end
		end,
	},

	['takeMoney'] = {
		moneyType = 'Game', --[[ 'Game' ou 'ElementData']]
		moneyElementData = 'Money', --[[ elementData de Dinheiro. Caso use o dinheiro do jogo, basta ignorar. ]]
		moneyVipData = 'VIPMoney',
	},

	['presets'] = {
		['male'] = {
			['whi'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.meio', 'body.hands1', 'body.hands2', 'body.arm1', 'body.arm2'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legs1', 'body.legs2', 'body.coxa', 'body.heel'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feet'}},
			},
			['bla'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.meio', 'body.hands1', 'body.hands2', 'body.arm1', 'body.arm2'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legs1', 'body.legs2', 'body.coxa', 'body.heel'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feet'}},
			},
			['pak'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.meio', 'body.hands1', 'body.hands2', 'body.arm1', 'body.arm2'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legs1', 'body.legs2', 'body.coxa', 'body.heel'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feet', 'body.heel'}},
			},
			['chi'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.meio', 'body.hands1', 'body.hands2', 'body.arm1', 'body.arm2'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legs1', 'body.legs2', 'body.coxa', 'body.heel'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feet'}},
			},
			['ara'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.meio', 'body.hands1', 'body.hands2', 'body.arm1', 'body.arm2'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legs1', 'body.legs2', 'body.coxa', 'body.heel'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feet'}},
			},
			['lat'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.meio', 'body.hands1', 'body.hands2', 'body.arm1', 'body.arm2'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legs1', 'body.legs2', 'body.coxa', 'body.heel'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feet'}},
			},
		},
		['female'] = {
			['whi'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.armleft', 'body.armright', 'body.handleft', 'body.handright'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legright', 'body.legleft'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feetright', 'body.feetleft', 'body.calfleft', 'body.calfright'}},
			},
			['bla'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.armleft', 'body.armright', 'body.handleft', 'body.handright'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legright', 'body.legleft'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feetright', 'body.feetleft', 'body.calfleft', 'body.calfright'}},
			},
			['pak'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.armleft', 'body.armright', 'body.handleft', 'body.handright'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legright', 'body.legleft'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feetright', 'body.feetleft', 'body.calfleft', 'body.calfright'}},
			},
			['chi'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.armleft', 'body.armright', 'body.handleft', 'body.handright'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legright', 'body.legleft'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feetright', 'body.feetleft', 'body.calfleft', 'body.calfright'}},
			},
			['ara'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.armleft', 'body.armright', 'body.handleft', 'body.handright'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legright', 'body.legleft'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feetright', 'body.feetleft', 'body.calfleft', 'body.calfright'}},
			},
			['lat'] = {
				['torso'] = {img = 'torso.sha256', parts = {'body.torso', 'body.armleft', 'body.armright', 'body.handleft', 'body.handright'}},
				['legs'] = {img = 'legs.sha256', parts = {'body.legright', 'body.legleft'}},
				['feet'] = {img = 'feet.sha256', parts = {'body.feetright', 'body.feetleft', 'body.calfleft', 'body.calfright'}},
			},
		},
    },

	['bodyparts'] = {
		['male'] = {
			['torso'] = {'body.torso', 'body.arm1', 'body.arm2', 'body.meio', 'body.hands1', 'body.hands2' },
			['legs'] = {'body.legs1', 'body.legs2', 'body.coxa'},
			['feet'] = {'body.feet', 'body.heel'},
			['head'] = {'body.head'},
		},
		['female'] = {
			['torso'] = {'body.torso', 'body.armleft', 'body.armright', 'body.handleft', 'body.handright'},
			['legs'] = {'body.legright', 'body.legleft'},
			['feet'] = {'body.feetright', 'body.feetleft', 'body.calfleft', 'body.calfright'},
			['head'] = {'body.head'},
		},
	},

	['skintone'] = { -- Texturas do corpo {Parte do corpo, modelo (TXD), Número PNG}
		['female'] = {
			{'torso', 'body.torso'},
			{'torso', 'body.armleft'},
			{'torso', 'body.armright'},
			{'torso', 'body.handleft'},
			{'torso', 'body.handright'},
			{'legs', 'body.legright'},
			{'legs', 'body.legleft'},
			{'feet', 'body.feetright'},
			{'feet', 'body.feetleft'},
			{'feet', 'body.calfleft'},
			{'feet', 'body.calfright'},
			{'head', 'body.head'},
		},
		
		['male'] = {
			{'torso', 'body.torso', 1},
			{'torso', 'body.meio', 1},
			{'torso', 'body.arm1', 1},
			{'torso', 'body.arm2', 1},
			{'torso', 'body.hands1', 1},
			{'torso', 'body.hands2', 1},
			{'legs', 'body.legs1', 2},
			{'legs', 'body.legs2', 2},
			{'legs', 'body.coxa', 2},
			{'head', 'body.head', 4},
			{'feet', 'body.feet', 3},
			{'feet', 'body.heel', 3},
		},
	},

	['desctbody'] = {
		['male'] = { -- [Modelo] = {Partes do corpo a serem removida quando a roupa for aplicada}
			['camisa.padrao'] = {'body.torso', 'body.meio'},
			['camisa.frank'] = {'body.torso', 'body.arm1', 'body.arm2', 'body.meio'},
			['camisa.polo'] = {'body.torso', 'body.meio'},
			['camisa.praia'] = {'body.torso'},
			['camisa.regata'] = {''},
			['camisa.media'] = {'body.torso', 'body.meio'},
			['casaco.frio'] = {'body.torso', 'body.arm1', 'body.arm2'},
			['casaco.jaqueta'] = {'body.torso', 'body.arm1', 'body.arm2'},
			['casaco.moletom'] = {'body.torso', 'body.arm1', 'body.arm2'},
			['casaco.adidas'] = {'body.torso', 'body.arm1', 'body.arm2'},
			['bermuda.camo'] = {'body.coxa'},
			['bermuda.padrao'] = {'body.coxa'},
			['calca.jeans'] = {'body.legs1', 'body.legs2', 'body.coxa'},
			['calca.larga'] = {'body.legs1', 'body.legs2', 'body.coxa'},
			['pe.tenis1'] = {'body.feet'},
			['pe.tenis2'] = {'body.feet'},
			['pe.tenis3'] = {'body.feet'},
			['pe.sandalia'] = {''},
			['pe.chinelo'] = {''},
			['pe.sapatosocial'] = {'body.feet'},
			['Cabelo1'] = {''},
			['Cabelo2'] = {''},
			['Cabelo3'] = {''},
			['Cabelo4'] = {''},
			['chapeu.vaqueiro'] = {''},
			['capacete-moto'] = {''},
			['capacete-padrao'] = {''},
			['oculos.padrao'] = {''},
			['bone.padrao'] = {''},
			['terno.blusa'] = {'body.torso', 'body.arm1', 'body.arm2'},
			['terno.calca'] = {'body.coxa', 'body.legs1', 'body.legs2'},
			['terno.meio'] = {'body.meio'},
			['body.cueca'] = {''},
			['sport.shoes'] = {'body.feet'}
		},
		['female'] = { -- [Modelo] = {Partes do corpo a serem removida quando a roupa for aplicada}
			['squash.tshirt'] = {'body.torso', 'body.biquinicima'},
			['squash.hoodie'] = {'body.torso', 'body.biquinicima', 'body.armleft', 'body.armright'},
			['squash.dress'] = {'body.biquinicima'},
			['squash.bunny'] = {'body.biquinicima', 'body.armleft', 'body.armright', 'body.torso'},
			['squash.top'] = {'body.biquinicima'},
			-------
			['squash.bucket'] = {''},
			['squash.backpack'] = {''},
			['squash.mask'] = {''},
			['squash.maskcv'] = {''},
			['squash.colete'] = {''},
			['squash.watch'] = {''},
			['squash.glasses'] = {''},
			['squash.bandana'] = {'squash.bucket'},
			-------
			['squash.biquinicima'] = {'body.biquinicima'},
			['squash.biquinibaixo'] = {'body.biquinibaixo'},
			-------
			['squash.cargo'] = {'body.biquinibaixo','body.legleft','body.legright'},
			['squash.jogger'] = {'body.biquinibaixo','body.legleft','body.legright'},
			['squash.saia'] = {'body.biquinibaixo'},
			['squash.saiaescolar'] = {'body.biquinibaixo'},
			['squash.short'] = {'body.biquinibaixo'},
			-------
			['squash.airmax'] = {'body.feetright', 'feetleft'},
			['squash.jordan'] = {'body.feetright', 'feetleft'},
			['squash.bota'] = {'body.feetleft', 'body.calfleft','body.feetright', 'body.calfright'},
			['squash.chinelo'] = {''},
			['squash.tornozeleira'] = {''},
			-------
			['hair1'] = {''},
			['hair2'] = {''},
			['hair3'] = {''},
			['hair4'] = {''},
		},
	},
}