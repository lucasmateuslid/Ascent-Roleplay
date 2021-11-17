addEvent('Suspiro.getInteractions', true)
addEventHandler('Suspiro.getInteractions', root,
    function (player, element)

        local interactions = {}
        local type = getElementType(element)
        
        table.insert(interactions, {'Fechar', 'files/icons/cross_x.png'})

        if type == 'player' then

            table.insert(interactions, {'Enviar Dinheiro', 'files/icons/pay.png', 'Suspiro.payMoneyDX', client = true})
            table.insert(interactions, {'Beijar', 'files/icons/kiss.png', 'Suspiro.KissSolicitation'})
            table.insert(interactions, {'Revistar', 'files/icons/detector.png', 'Suspiro.revistarJogador'})

            if isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(player)), aclGetGroup (config['ACLs'].policial)) then

                table.insert(interactions, {'Armas', 'files/icons/list.png', 'Suspiro.abordarJogador'})
                table.insert(interactions, {'Agarrar', 'files/icons/carrying.png', 'SS:Agarrar'})
                table.insert(interactions, {'Algemar', 'files/icons/cuff.png', 'Suspiro.algemarJogador'})
                table.insert(interactions, {'Colocar na Viatura', 'files/icons/trunk.png', 'Suspiro.colocarNoVeiculo'})
                table.insert(interactions, {'Apreender Armas', 'files/icons/detector.png', 'Suspiro.apreenderIlegais', 'arma'})
                table.insert(interactions, {'Apreender Porte', 'files/icons/detector.png', 'Suspiro.apreenderIlegais', 'porte'})

            elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(player)), aclGetGroup (config['ACLs'].gang)) then

                table.insert(interactions, {'Colocar Capuz', 'files/icons/capuz.png', 'Suspiro.encapuzarJogador'})
                table.insert(interactions, {'Amarrar', 'files/icons/cuff.png', 'Suspiro.algemarJogador'})
                table.insert(interactions, {'Colocar no Veiculo', 'files/icons/trunk.png', 'Suspiro.colocarNoVeiculo'})

            elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(player)), aclGetGroup (config['ACLs'].samu)) then

                table.insert(interactions, {'Agarrar', 'files/icons/carrying.png', 'SS:Agarrar'})
                table.insert(interactions, {'Curar', 'files/icons/heart.png', 'SS:Curar_Jogador'})

            end
        end

        triggerClientEvent(player, 'interactionInsert', player, interactions)

    end
)