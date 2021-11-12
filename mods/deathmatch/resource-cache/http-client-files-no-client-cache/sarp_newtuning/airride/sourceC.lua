local screenX, screenY = guiGetScreenSize()

local moveDiffX, moveDiffY = 0, 0
local absX, absY = 0, 0
local isMovePanel = false
local renderPanel = false

local panelPosX = screenX / 2
local panelPosY = screenY / 2

local panelw, panelh = 125, 175
local panelx, panely = (screenX/2 - panelw/2) + screenX/2 - 100, (screenY/2 - panelh/2)

local responsiveMultipler = exports.sarp_hud:getResponsiveMultipler()

local function respc(x)
	return math.ceil(x * responsiveMultipler)
end

local Roboto = exports.sarp_assets:loadFont("Roboto-Regular.ttf", respc(35), false, "antialiased")

local kep = dxCreateTexture("files/nyil.png", "dxt5", true, "clamp")

local buttons = {}
local activeButton = false
local selected = 0

local lastClick = getTickCount()

addCommandHandler("airride",
    function(command)
        if localPlayer.vehicle then
            if tonumber((localPlayer.vehicle:getData("vehicle.tuningData") or {})["airride"] or 0) == 1 then 
                if not renderPanel then
                    renderPanel = true
                    oldLevel = tonumber((localPlayer.vehicle:getData("vehicle.tuningDataa") or {})["airrideLevel"] or 3)
                    addEventHandler("onClientClick", root, onClickArride)
                else
                    closeAirride()
                end
           end
        end
    end
)

function closeAirride()
    if renderPanel then
        renderPanel = false

        local tuningData = localPlayer.vehicle:getData("vehicle.tuningData") or {}
        tuningData["airrideLevel"] = oldLevel 
        localPlayer.vehicle:setData("vehicle.tuningData", tuningData)
        exports.sarp_newhandling:refreshHandling(localPlayer.vehicle)
        removeEventHandler("onClientClick", root, onClickArride)
    end
end

function renderAirride()
    if renderPanel then
        if tonumber((localPlayer.vehicle:getData("vehicle.tuningData") or {})["airride"] or 0) == 0 then 
            closeAirride()
        end

        if not localPlayer.vehicle then
            closeAirride()
        end

        absX, absY = 0, 0
        buttons = {}

        if isCursorShowing() then
            local relX, relY = getCursorPosition()

            absX = screenX * relX
            absY = screenY * relY
        end

        if isCursorShowing() and isMovePanel then
            panelx = absX - moveDiffX
            panely = absY - moveDiffY
        end

        dxDrawRectangle(panelx, panely, panelw, panelh, tocolor(20, 20, 20, 240))

        dxDrawImage(panelx + 13, panely + 15, 100, 25, kep, 0, 0, 0)
        buttons["button:up"] = {panelx + 13, panely + 15, 125, 50}

        dxDrawImage(panelx + 13, panely + 135, 100, 25, kep, 180, 0, 0)
        buttons["button:down"] = {panelx + 13, panely + 135, 125, 50}

        local airrideLevel = tonumber((localPlayer.vehicle:getData("vehicle.tuningData") or {})["airrideLevel"] or 3)

        dxDrawText(airrideLevel, panelx + 45, panely, panelx + 45, panely + panelh, tocolor(130, 130, 130, 255), 1, Roboto, "left", "center", false, false, false, true)

        local cursorX, cursorY = getCursorPosition()

        activeButton = false

        if cursorX and cursorY then
            cursorX = cursorX * screenX
            cursorY = cursorY * screenY

            for k, v in pairs(buttons) do
                if cursorX >= v[1] and cursorX <= v[1] + v[3] and cursorY >= v[2] and cursorY <= v[2] + v[4] then
                    activeButton = k
                end
            end
        end
    end
end
addEventHandler("onClientRender", root, renderAirride)

addEventHandler("onClientVehicleStartExit", getRootElement(),
    function (vehicle, seat)
        if renderPanel then
            renderPanel = false
            removeEventHandler("onClientClick", root, onClickArride)
        end
    end
)

function onClickArride(button, state, absX, absY, worldX, worldY, worldZ, clickedWorld)
    if button == "left" then
        if activeButton and state == "down" then
            local button = split(activeButton, ":")

            if button[2] == "down" then
                if getTickCount() - lastClick > 3000 then
                    local tuningData = localPlayer.vehicle:getData("vehicle.tuningData") or {}
                    tuningData["airrideLevel"] = math.max(1, tonumber(tuningData["airrideLevel"] or 3) - 1)
                    localPlayer.vehicle:setData("vehicle.tuningData", tuningData)
                    playSound("files/sounds/airride.mp3")
                    exports.sarp_newhandling:refreshHandling(localPlayer.vehicle)

                    lastClick = getTickCount()
                end
            elseif button[2] == "up" then
                if getTickCount() - lastClick > 3000 then
                    local tuningData = localPlayer.vehicle:getData("vehicle.tuningData") or {}
                    tuningData["airrideLevel"] = math.min(5, tonumber(tuningData["airrideLevel"] or 3) + 1)
                    localPlayer.vehicle:setData("vehicle.tuningData", tuningData)
                    playSound("files/sounds/airride.mp3")
                    exports.sarp_newhandling:refreshHandling(localPlayer.vehicle)

                    lastClick = getTickCount()
                end
            end
        end

        if not isMovePanel and not activeButton then
            if state == "down" then
                if absX >= panelx and absX <= panelx + panelw and absY >= panely and absY <= panely + panelh then
                    moveDiffX = absX - panelx
                    moveDiffY = absY - panely
                    isMovePanel = true
                    return
                end
            end
        elseif state == "up" and isMovePanel then
            isMovePanel = false
            moveDiffX, moveDiffY = 0, 0
        end
    end
end
