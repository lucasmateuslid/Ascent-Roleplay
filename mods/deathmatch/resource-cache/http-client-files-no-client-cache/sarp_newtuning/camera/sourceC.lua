cameraSettings = {}

function cameraRender()
    local _, _, _, _, _, _, roll, fov = getCameraMatrix()
    local cameraZoomProgress = (getTickCount() - cameraSettings["zoomTick"]) / 500
    local cameraZoomAnimation = interpolateBetween(fov, 0, 0, cameraSettings["zoom"], 0, 0, cameraZoomProgress, "Linear")

    if cameraSettings["moveState"] == "moveToElement" then
        local currentCameraX, currentCameraY, currentCameraZ, currentCameraRotX, currentCameraRotY, currentCameraRotZ = getCameraMatrix()
        local cameraProgress = (getTickCount() - cameraSettings["moveTick"]) / 1000
        local cameraX, cameraY, cameraZ, componentX, componentY, componentZ = _getCameraPosition("component")
        local newCameraX, newCameraY, newCameraZ = interpolateBetween(currentCameraX, currentCameraY, currentCameraZ, cameraX, cameraY, cameraZ, cameraProgress, "Linear")
        local newCameraRotX, newCameraRotY, newCameraRotZ = interpolateBetween(currentCameraRotX, currentCameraRotY, currentCameraRotZ, componentX, componentY, componentZ, cameraProgress, "Linear")
        local newCameraZoom = interpolateBetween(fov, 0, 0, 60, 0, 0, cameraProgress, "Linear")

        setCameraMatrix(newCameraX, newCameraY, newCameraZ, newCameraRotX, newCameraRotY, newCameraRotZ, roll, newCameraZoom)

        if cameraProgress > 0.5 then
            cameraSettings["moveState"] = "freeMode"
            cameraSettings["zoom"] = 60
        end
    elseif cameraSettings["moveState"] == "backToVehicle" then
        local currentCameraX, currentCameraY, currentCameraZ, currentCameraRotX, currentCameraRotY, currentCameraRotZ = getCameraMatrix()
        local cameraProgress = (getTickCount() - cameraSettings["moveTick"]) / 1000
        local cameraX, cameraY, cameraZ, vehicleX, vehicleY, vehicleZ = _getCameraPosition("vehicle")
        local newCameraX, newCameraY, newCameraZ = interpolateBetween(currentCameraX, currentCameraY, currentCameraZ, cameraX, cameraY, cameraZ, cameraProgress, "Linear")
        local newCameraRotX, newCameraRotY, newCameraRotZ = interpolateBetween(currentCameraRotX, currentCameraRotY, currentCameraRotZ, vehicleX, vehicleY, vehicleZ, cameraProgress, "Linear")
        local newCameraZoom = interpolateBetween(fov, 0, 0, 60, 0, 0, cameraProgress, "Linear")

        setCameraMatrix(newCameraX, newCameraY, newCameraZ, newCameraRotX, newCameraRotY, newCameraRotZ, roll, newCameraZoom)

        if cameraProgress > 0.5 then
            cameraSettings["moveState"] = "freeMode"
            cameraSettings["zoom"] = 60
        end
    elseif cameraSettings["moveState"] == "freeMode" then
        local cameraX, cameraY, cameraZ, elementX, elementY, elementZ = _getCameraPosition("both")

        setCameraMatrix(cameraX, cameraY, cameraZ, elementX, elementY, elementZ, roll, cameraZoomAnimation)

        if getKeyState("mouse1") and not isCursorShowing() and not isMTAWindowActive() then
            cameraSettings["freeModeActive"] = true
        else
            cameraSettings["freeModeActive"] = false
        end
    end
end

function _getCameraPosition(element)
	if element == "component" then
		local componentX, componentY, componentZ = getVehicleComponentPosition(getPedOccupiedVehicle(localPlayer), cameraSettings["viewingElement"])
		local elementX, elementY, elementZ = getPositionFromElementOffset(getPedOccupiedVehicle(localPlayer), componentX, componentY, componentZ)
		local elementZ = elementZ + 0.2

		local cameraX = elementX + math.cos(cameraSettings["currentX"]) * cameraSettings["distance"]
		local cameraY = elementY + math.sin(cameraSettings["currentY"]) * cameraSettings["distance"]
		local cameraZ = elementZ + math.sin(cameraSettings["currentZ"]) * cameraSettings["distance"]

		return cameraX, cameraY, cameraZ, elementX, elementY, elementZ
	elseif element == "vehicle" then
		local elementX, elementY, elementZ = getElementPosition(getPedOccupiedVehicle(localPlayer))
		local elementZ = elementZ + 0.2

		local cameraX = elementX + math.cos(cameraSettings["currentX"]) * cameraSettings["distance"]
		local cameraY = elementY + math.sin(cameraSettings["currentY"]) * cameraSettings["distance"]
		local cameraZ = elementZ + math.sin(cameraSettings["currentZ"]) * cameraSettings["distance"]

		return cameraX, cameraY, cameraZ, elementX, elementY, elementZ
	elseif element == "both" then
		if type(cameraSettings["viewingElement"]) == "string" then
			local componentX, componentY, componentZ = getVehicleComponentPosition(getPedOccupiedVehicle(localPlayer), cameraSettings["viewingElement"])

			elementX, elementY, elementZ = getPositionFromElementOffset(getPedOccupiedVehicle(localPlayer), componentX, componentY, componentZ)
		else
			elementX, elementY, elementZ = getElementPosition(getPedOccupiedVehicle(localPlayer))
		end

		local elementZ = elementZ + 0.2

		local cameraX = elementX + math.cos(cameraSettings["currentX"]) * cameraSettings["distance"]
		local cameraY = elementY + math.sin(cameraSettings["currentY"]) * cameraSettings["distance"]
		local cameraZ = elementZ + math.sin(cameraSettings["currentZ"]) * cameraSettings["distance"]

		return cameraX, cameraY, cameraZ, elementX, elementY, elementZ
	end
end

function getPositionFromElementOffset(element, offsetX, offsetY, offsetZ)
	local elementMatrix = getElementMatrix(element)
    local elementX = offsetX * elementMatrix[1][1] + offsetY * elementMatrix[2][1] + offsetZ * elementMatrix[3][1] + elementMatrix[4][1]
    local elementY = offsetX * elementMatrix[1][2] + offsetY * elementMatrix[2][2] + offsetZ * elementMatrix[3][2] + elementMatrix[4][2]
    local elementZ = offsetX * elementMatrix[1][3] + offsetY * elementMatrix[2][3] + offsetZ * elementMatrix[3][3] + elementMatrix[4][3]

    return elementX, elementY, elementZ
end

function cameraCursorMove(cursorX, cursorY)
    if cameraSettings["freeModeActive"] then
        local differentX, differentY = cursorX - 0.5, cursorY - 0.5
        local cameraX = cameraSettings["currentX"] - differentX * cameraSettings["movingSpeed"]
        local cameraY = cameraSettings["currentY"] - differentX * cameraSettings["movingSpeed"]
        local cameraZ = cameraSettings["currentZ"] + (differentY * cameraSettings["movingSpeed"]) / math.pi

        cameraZ = math.max(cameraSettings["minimumZ"], math.min(cameraSettings["maximumZ"], cameraZ))

        cameraSettings["currentX"] = cameraX
        cameraSettings["currentY"] = cameraY
        cameraSettings["currentZ"] = cameraZ
    end
end
