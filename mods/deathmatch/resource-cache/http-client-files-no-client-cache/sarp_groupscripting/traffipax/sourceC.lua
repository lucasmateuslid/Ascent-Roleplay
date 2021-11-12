local traffiPos = {
	-- x, y, z, rotx, rotz, roty, maxSebesség, plusX, plusZ, sizeX, sizeY
	{1305.1343994141, -1685.7487792969, 13.546875, 0, 0, 0, 70, -30, -15, 30, 30},
	{1305.9074707031, -1554.0670166016, 13.546875, 0, 0, 180, 70, 0, -15, 30, 30},
	{1083.1704101563, -1416.8846435547, 13.661493301392, 0, 0, 110, 70, 0, 0, 30, 30},
	{2019.7873535156, -1762.7779541016, 13.553680419922, 0, 0, -110, 30, 0, -30, 30, 20},
	{1862.0297851563, -1476.658203125, 13.491640090942, 0, 0, -20, 70, -30, -25, 25, 30},
	{1801.2364501953, -1447.0787353516, 13.506776809692, 0, 0, -80, 30, -10, -25, 25, 10},
	{1623.9189453125, -1722.9273681641, 13.529151916504, 0, 0, -80, 30, -17, -35, 35, 17},
}

local colShape = {}
local traffis = {}
local megbaszva = false

local disableVehs = {
    [596] = true,
    [598] = true,
    [597] = true,
}

addEventHandler("onClientResourceStart", getRootElement(),
	function()
		for i, v in ipairs(traffiPos) do
			traffis[i] = createObject(1337, v[1],v[2],v[3]-1.04,v[4], v[5], v[6])
			colShape[i] = createColCuboid(v[1]+(v[9]), v[2]+(v[8]), v[3]-1, v[10], v[11], 6)
			setElementData(colShape[i], "c.id", i)
		end


        txd = engineLoadTXD("files/traffi_allo.txd") 
        col = engineLoadCOL("files/traffi_allo.col") 
        dff = engineLoadDFF("files/traffi_allo.dff", 0) 
        
        engineImportTXD(txd, 1337) 
        engineReplaceCOL(col, 1337) 
        engineReplaceModel(dff, 1337) 
	end
)

addEventHandler("onClientColShapeHit", getRootElement(),
	function(hitPlayer)
		if hitPlayer ~= localPlayer then return end
		if not isPedInVehicle(localPlayer) then return end
		
		if getPedOccupiedVehicleSeat(localPlayer) == 0 then
			if megbaszva then return end
            if disableVehs[getVehicleID(getPedOccupiedVehicle(localPlayer))] then return end
            if getElementData(getPedOccupiedVehicle(localPlayer), "sirenInVeh") then return end
			if not tonumber(getElementData(source, "c.id")) then return end
			if getElementData(source, "c.id") > 0 then
				if getVehicleType(getPedOccupiedVehicle(localPlayer)) == "Automobile" or getVehicleType(getPedOccupiedVehicle(localPlayer)) == "Bike" then
					for i, v in ipairs(traffiPos) do
						if getElementData(source, "c.id") == i then
							if (getVehicleSpeed() > tonumber(v[7]+getVehicleSpeed()/10)) then
								local price = calcPrice(getVehicleSpeed() - v[7])/10 * 20000
								outputChatBox("#32b3ef[UniteMTA - Traffipax]: #ffffffBemértek! Büntetésed: #d75959"..price.."$", 255, 255, 255, true)
								outputChatBox("#32b3ef[UniteMTA - Traffipax]: #ffffffSebességed: #32b3ef"..math.ceil(getVehicleSpeed()).." KM/h#ffffff, Limit: #32b3ef"..v[7].."KM/h" , 255, 255, 255, true)
								setElementData(localPlayer, "char.Money", getElementData(localPlayer, "char.Money") - tonumber(price))
								megbaszva = true
							end
						end
					end
				end
			end
		end
	end
)

addEventHandler("onClientColShapeLeave", root,
	function(hitPlayer)
		if hitPlayer ~= localPlayer then return end
		if not isPedInVehicle(localPlayer) then return end
		
		
		if getPedOccupiedVehicleSeat(localPlayer) == 0 then
			if not tonumber(getElementData(source, "c.id")) then return end
			if getElementData(source, "c.id") > 0 then
				if not megbaszva then return end
				megbaszva = false
			end
		end
	end
)

function calcPrice(a)
	if math.ceil(a) > 100 then
		return math.ceil(a*10/2)
	else
		return math.ceil(a*5/2)
	end
end

function getVehicleSpeed()
    if isPedInVehicle(getLocalPlayer()) then
	    local theVehicle = getPedOccupiedVehicle (getLocalPlayer())
        local vx, vy, vz = getElementVelocity (theVehicle)
        return math.sqrt(vx^2 + vy^2 + vz^2) * 165
    end
    return 0
end