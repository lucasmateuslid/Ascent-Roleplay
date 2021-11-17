local gui = {
    window = {},
	gridlist = {},
    label = {},
	edit = {},
	button = {},
	checkbox = {}
}

addEventHandler("onClientResourceStart", resourceRoot, function()
	gui.window[1] = guiCreateWindow(339, 225, 600, 390, "Painel Banimento", false)
	guiWindowSetSizable(gui.window[1], false)
	centerWindow(gui.window[1])
	
	gui.edit[1] = guiCreateEdit(200, 30, 200, 35, "Digite o ID...", false, gui.window[1])
	
	gui.label[1] = guiCreateLabel(0, 80, 600, 20, "==================================================================", false, gui.window[1])
	gui.label[2] = guiCreateLabel(20, 110, 80, 20, "Status:", false, gui.window[1])
	gui.label[3] = guiCreateLabel(20, 140, 150, 20, "Nome:", false, gui.window[1])
	gui.label[4] = guiCreateLabel(20, 170, 150, 20, "Conta:", false, gui.window[1])
	gui.label[5] = guiCreateLabel(20, 200, 280, 20, "Serial:", false, gui.window[1])
	gui.label[6] = guiCreateLabel(20, 230, 280, 20, "Vezes banido:", false, gui.window[1])
	gui.label[7] = guiCreateLabel(0, 260, 600, 20, "==================================================================", false, gui.window[1])
	
	gui.label[8] = guiCreateLabel(100, 290, 45, 20, "Tempo:", false, gui.window[1])
	gui.edit[2] = guiCreateEdit(145, 285, 120, 25, "Digite o tempo...", false, gui.window[1])
	
	gui.label[9] = guiCreateLabel(280, 290, 40, 20, "Motivo:", false, gui.window[1])
	gui.edit[3] = guiCreateEdit(320, 285, 200, 25, "Digite o motivo...", false, gui.window[1])
	
	gui.checkbox[1] = guiCreateCheckBox(150, 320, 70, 20, "Minuto(s)", false, false, gui.window[1])
	gui.checkbox[2] = guiCreateCheckBox(250, 320, 70, 20, "Hora(s)", false, false, gui.window[1])
	gui.checkbox[3] = guiCreateCheckBox(350, 320, 85, 20, "Permanente", false, false, gui.window[1])
	
	gui.button[1] = guiCreateButton(130, 350, 150, 30, "Punir", false, gui.window[1])
	gui.button[2] = guiCreateButton(320, 350, 150, 30, "Cancelar", false, gui.window[1])
	
	guiSetVisible(gui.window[1], false)
end)

function onClientOpenPanel()
	if guiGetVisible(gui.window[1]) then
		guiSetVisible(gui.window[1], false)
		showCursor(false)
		removeEventHandler("onClientGUIClick", guiRoot, fClientGUIClick)
		removeEventHandler("onClientGUIAccepted", guiRoot, fClientGUIAccepted)
		removeEventHandler("onClientGUIChanged", guiRoot, fClientGUIChanged)
	else
		guiSetVisible(gui.window[1], true)
		showCursor(true)
		addEventHandler("onClientGUIClick", guiRoot, fClientGUIClick)
		addEventHandler("onClientGUIAccepted", guiRoot, fClientGUIAccepted)
		addEventHandler("onClientGUIChanged", guiRoot, fClientGUIChanged)
	end
end	
addEvent("onClientOpenPanel" , true)
addEventHandler("onClientOpenPanel", resourceRoot, onClientOpenPanel)

function onClientSetInfo(type, status, nome, conta, serial, vezes)
	if type == "info" then
		guiSetText(gui.label[2], "Status: "..status)
		guiSetText(gui.label[3], "Nome: "..nome)
		guiSetText(gui.label[4], "Conta: "..conta)
		guiSetText(gui.label[5], "Serial: "..serial)
		guiSetText(gui.label[6], "Vezes banido: "..vezes)
	elseif type == "clearEdit" then
		guiSetText(gui.edit[1], "")
		guiSetText(gui.edit[2], "")
		guiSetText(gui.edit[3], "")
		guiSetText(gui.label[2], "Status:")
		guiSetText(gui.label[3], "Nome:")
		guiSetText(gui.label[4], "Conta:")
		guiSetText(gui.label[5], "Serial:")
		guiSetText(gui.label[6], "Vezes banido:")
		if guiCheckBoxGetSelected(gui.checkbox[1]) then
			guiCheckBoxSetSelected(gui.checkbox[1], false)
		end
		if guiCheckBoxGetSelected(gui.checkbox[2]) then
			guiCheckBoxSetSelected(gui.checkbox[2], false)
		end
		if guiCheckBoxGetSelected(gui.checkbox[3]) then
			guiCheckBoxSetSelected(gui.checkbox[3], false)
		end
	end
end
addEvent("onClientSetInfo" , true)
addEventHandler("onClientSetInfo", resourceRoot, onClientSetInfo)

function fClientGUIChanged(theElement)
	if theElement == gui.edit[1] or theElement == gui.edit[2] then
		local currText = guiGetText(theElement)
		local newText = string.gsub(currText, "[^0-9]", "")
		if newText ~= currText then
			guiSetText(theElement, newText)
		end
	end
end

function fClientGUIAccepted()
	if source == gui.edit[1] then
		local ID = tonumber(guiGetText(source))
		if ID and ID ~= "" then
			triggerServerEvent("onPanelManager", resourceRoot, "buscar", ID)
		else
			guiSetText(gui.label[2], "Status:")
			guiSetText(gui.label[3], "Nome:")
			guiSetText(gui.label[4], "Conta:")
			guiSetText(gui.label[5], "Serial:")
			guiSetText(gui.label[6], "Vezes banido:")
		end
	end
end

function fClientGUIClick(button)
	if button == "left" then
		if source == gui.edit[1] then
			if guiGetText(source) == "Digite o ID..." then
				guiSetText(source, "")
			end
		elseif source == gui.edit[2] then
			if guiGetText(source) == "Digite o tempo..." then
				guiSetText(source, "")
			end
		elseif source == gui.edit[3] then
			if guiGetText(source) == "Digite o motivo..." then
				guiSetText(source, "")
			end
			guiSetInputMode("no_binds_when_editing")
		elseif source == gui.checkbox[1] then
			if guiCheckBoxGetSelected(gui.checkbox[2]) then
				guiCheckBoxSetSelected(gui.checkbox[2], false)
			end
			if guiCheckBoxGetSelected(gui.checkbox[3]) then
				guiCheckBoxSetSelected(gui.checkbox[3], false)
			end
			if guiGetText(gui.edit[2]) == "0" then
				guiSetText(gui.edit[2], "")
			end
		elseif source == gui.checkbox[2] then
			if guiCheckBoxGetSelected(gui.checkbox[1]) then
				guiCheckBoxSetSelected(gui.checkbox[1], false)
			end
			if guiCheckBoxGetSelected(gui.checkbox[3]) then
				guiCheckBoxSetSelected(gui.checkbox[3], false)
			end
			if guiGetText(gui.edit[2]) == "0" then
				guiSetText(gui.edit[2], "")
			end
		elseif source == gui.checkbox[3] then
			if guiCheckBoxGetSelected(gui.checkbox[1]) then
				guiCheckBoxSetSelected(gui.checkbox[1], false)
			end
			if guiCheckBoxGetSelected(gui.checkbox[2]) then
				guiCheckBoxSetSelected(gui.checkbox[2], false)
			end
			if guiGetText(gui.edit[2]) ~= "0" then
				guiSetText(gui.edit[2], "0")
			end
		elseif source == gui.button[1] then
			local ID = tonumber(guiGetText(gui.edit[1]))
			local getTime = guiGetText(gui.edit[2])
			local getReason = guiGetText(gui.edit[3])
			if ID then 
				if getTime ~= "Digite o tempo..." and getTime ~= "" then
					if getReason ~= "Digite o motivo..." and getReason ~= "" then
						if guiCheckBoxGetSelected(gui.checkbox[1]) then
							getTime = getTime * 60
						elseif guiCheckBoxGetSelected(gui.checkbox[2]) then
							getTime = getTime * 3600
						elseif guiCheckBoxGetSelected(gui.checkbox[3]) then
							getTime = 0
						else
							return outputChatBox("Marque um checkbox", 255, 0, 0)
						end
						triggerServerEvent("onPanelManager", resourceRoot, "banir", ID, getReason, getTime)
					else
						outputChatBox("Insira um motivo", 255, 0, 0)
					end
				else
					outputChatBox("Insira um tempo", 255, 0, 0)
				end
			else
				outputChatBox("Insira um ID", 255, 0, 0)
			end
		elseif source == gui.button[2] then
			if guiGetVisible(gui.window[1]) then
				guiSetVisible(gui.window[1], false)
				showCursor(false)
				removeEventHandler("onClientGUIClick", guiRoot, fClientGUIClick)
				removeEventHandler("onClientGUIAccepted", guiRoot, fClientGUIAccepted)
				removeEventHandler("onClientGUIChanged", guiRoot, fClientGUIChanged)
			end
		end
	end
end

function centerWindow(center_window)
    local screenW, screenH = guiGetScreenSize()
    local windowW, windowH = guiGetSize(center_window, false)
    local x, y = (screenW - windowW) /2,(screenH - windowH) /2
    return guiSetPosition(center_window, x, y, false)
end