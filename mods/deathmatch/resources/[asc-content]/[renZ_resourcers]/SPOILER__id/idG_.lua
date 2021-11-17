Config = {
    ['ID'] = {
        ['ACL'] = 'Console', -- ACL
        ['CMD'] = 'setid', -- Comando para setar ID | /setid [ID] [NEWID]
        
        ['ID_INIT'] = 10, -- Id que ira começar a registrar! 
        
        ['Infobox'] = function( e , m , t )
            triggerClientEvent( e , 'showInfobox' , e , m , t ) -- Evento da sua infobox!
        end, 
    },
}