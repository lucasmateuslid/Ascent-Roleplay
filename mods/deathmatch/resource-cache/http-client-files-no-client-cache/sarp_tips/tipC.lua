 local oldRand = 0

local infos = {
	{"Figyelj az éhség szintedre mert ha túl alacsony akkor a HP-d is csökkeni fog."},
	{"Az adminok listáját a dashboardban az 'adminok' fülben tekintheted meg."},
	{"A Prémium Panelt az 'F7'-gomb lenyomásával nyithatod meg."},
	{"Bugot találtál? Jelezd egy adminisztrátornak."},
	{"Discord szerverünk: discord.io/unitemta"},
	{"Egyedi autót, skint vagy birtokot, szeretnél? Keress fel egy Tulajdonost."},
	{"Frakció igényléssel kapcsolatos információk: discord.io/unitemta"},
	{"Munkát felvenni/leadni a városházán tudsz."},
	{"Voice-t a 'Z'-betű lenyomásával tudod használni."},
	{"A járműved ablakát 'F4' gomb lenyomásával tudod lehúzni/felhúzni."},
	
}

--[[function playerSpawn(dataName, oldValue)
	if source == localPlayer and dataName == "loggedIn" and oldValue == false then
		setTimer(showInfo, 30000, 1)
	end
end
addEventHandler("onClientElementDataChange", getRootElement(), playerSpawn)]]--

function showInfo()
	local rand
	repeat
		rand = math.random(1, #infos)
	until oldRand ~= rand
	oldRand = rand
	outputChatBox("#43B2E6[Tipp]:#FFFFFF " .. infos[rand][1] .. "#FFFFFF ", 255, 255, 255, true)
	--setTimer(showInfo, 300000, 1)
end

addEventHandler("onClientResourceStart", getResourceRootElement(getThisResource()),
	function ()
		showInfo()
		setTimer(showInfo, 300000, 0)
	end
)