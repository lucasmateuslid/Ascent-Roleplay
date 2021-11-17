addEventHandler('onClientResourceStart',resourceRoot,function () 
	txd = engineLoadTXD( 'files/txd/mascara.txd' ) 
	engineImportTXD( txd, 1455 ) 
	dff = engineLoadDFF('files/txd/mascara.dff', 1455) 
	engineReplaceModel( dff, 1455 )
end) 

local screenW, screenH = guiGetScreenSize()
local resW, resH = 1366,768
local x, y = (screenW/resW), (screenH/resH)

function dxCapuz ()
	dxDrawRectangle(x*0, y*0, x*1366, y*768, tocolor(0, 0, 0, 255), false)
end 

addEvent("Suspiro.openCapuzDX", true)
addEventHandler("Suspiro.openCapuzDX", getRootElement(), function()
    if not isEventHandlerAdded("onClientRender", getRootElement(), dxCapuz) then
        addEventHandler("onClientRender" , root , dxCapuz)
        showChat(false)
    else
        removeEventHandler ("onClientRender" , root, dxCapuz)
        showChat(true)
    end
end)

function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
	if 
		type( sEventName ) == 'string' and 
		isElement( pElementAttachedTo ) and 
		type( func ) == 'function' 
	then
		local aAttachedFunctions = getEventHandlers( sEventName, pElementAttachedTo )
		if type( aAttachedFunctions ) == 'table' and #aAttachedFunctions > 0 then
			for i, v in ipairs( aAttachedFunctions ) do
				if v == func then
					return true
				end
			end
		end
	end

	return false
end