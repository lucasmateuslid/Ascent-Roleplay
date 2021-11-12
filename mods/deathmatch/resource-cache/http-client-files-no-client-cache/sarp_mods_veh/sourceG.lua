availableMods = {
	-- [Fájl elérés] = {model id vagy model neve, jármű neve - ha nincs az alap model neve lesz, kikapcsolható-e}
	["admiral"] = {445, "BMW M5 E60", false}, -- kész
	["alpha"] = {602, "Audi Sport Quattro '83", false}, -- kész
	["ambulan"] = {416, "Mercedes Sprinter", false},
	["banshee"] = {429, "Lexus LFA", false}, -- kész
	["barracks"] = {433, "Barracks", false},
	["bfinjection"] = {424, "BF Injection", false},
	["blistac"] = {496, "Volkswagen Scirocco TSI", false},
	["bmx"] = {481, "BMX", false},
	["boxville"] = {498, "Boxville", false},
	["bravura"] = {401, "Ford Focus SVT", false}, -- kész
	["buffalo"] = {402, "Pontiac Firebird", false}, -- kész
	["bullet"] = {541, "Chevrolet Camaro ZL1", false}, -- kész
	["bus"] = {431, "Busz", false},
	["cabbie"] = {438, "Mercedes-Benz e250 Estate", false}, -- kész
	["cadrona"] = {527, "Ford Mustang GT 2014", false}, -- kész
	["camper"] = {483, "Barkas B1000-1", false},
	["cargobob"] = {548, "Cargobob", false},
	["cheetah"] = {415, "Bugatti Veyron SS", false}, -- kész
	["clover"] = {542, "Honda CR-X SiR '90", false}, -- kész
	["club"] = {589, "Volkswagen Golf 2", false},
	["comet"] = {480, "Porsche 918 Spyder", false}, -- kész
	["copcarsf"] = {597, "Opel Astra H", false}, -- kész 
	["copcarvg"] = {596, "BMW M5 Police", false}, -- kész
	["copmitsu"] = {598, "Audi RS6 Police", false}, -- kész
	["elegant"] = {507, "Mercedes-Benz e500 w124", false}, -- kész
	["emperor"] = {585, "Audi 80", false}, -- kész
	["enforcer"] = {427, "Enforcer", false},
	["euros"] = {587, "Nissan GT-R", false}, -- kész
	["faggio"] = {462, "Honda Click", false},
	["elegy"] = {562, "Nissan Skyline R34"}, -- kész
	["fcr900"] = {521, "Ducati Desmosedici RR", false},
	["feltzer"] = {533, "Audi R8 Spyder", false}, -- kész
	["fire"] = {407, "Tűzoltó", false},
	["freeway"] = {463, "Harley Davidson Knucklehead", false},
	["glendale"] = {466, "Mercedes-Benz C63 AMG", false}, -- kész
	["greenwood"] = {492, "BMW 5 Series F10", false}, -- kész
	["heli"] = {497, "Rendrőségi Maverick", false},
	["hermes"] = {474, "Volkswagen Beetle 1963", false},
	["hotrina"] = {494, "Mercedes-Benz SLS AMG", false}, -- kész
	["hotrinb"] = {502, "Weismann GT MF4-CS", false}, -- kész
	["hotring"] = {503, "Bugatti Chiron", false}, -- kész
	["huntley"] = {579, "Range Rover Sport SC", false}, -- kész
	["infernus"] = {411, "Ferrari 488 Pista", false}, -- kész
	["intruder"] = {546, "Lada 2107", false},
	["jesseboat"] = {493, "Lampadati Toro", false},
	--["journey"] = {508, "Journey Lakókocsi", false},
	["landstal"] = {400, "BMW X5", false}, -- kész
	["majestic"] = {517, "Chevrolet Chevelle SS '67", false},
	["manana"] = {410, "Volkswagen Golf 1", false},
	["merit"] = {551, "BMW 750i e38", false}, -- kész
	["mesa"] = {500, "Jeep Wrangler", false},
	["regina"] = {479, "Mitsubishi Lancer Evo X", false}, -- kész
	["mtbike"] = {510, "Merida Dual Thrust", false},
	["nebula"] = {516, "Mercedes-Benz SEL300", false}, -- kész
	["newsvan"] = {582, "Newsvan", false},
	["nrg500"] = {522, "BMW S 1000", false},
	["oceanic"] = {467, "Chevrolet Caprice '87", false}, -- kész
	["packer"] = {443, "Packer", false},
	["patriot"] = {470, "Hummer H1", false}, -- kész
	["perennial"] = {404, "Audi RS6 C7", false}, -- kész
	["phoenix"] = {603, "Dodge Coronett 440", false}, -- kész
	["pony"] = {413, "Ford Econoline", false},
	["premier"] = {426, "Dodge Demon SRT", false}, -- kész
	["primo"] = {547, "Volkswagen Bora", false},
	["rancher"] = {489, "Mercedes Benz G65", false}, -- kész
	["rancher2"] = {505, "Rancher Lure", false},
	["reefer"] = {453, "Reefer", false},
	["rustler"] = {476, "Rustler", false},
	["sabre"] = {475, "Plymouth Hemi Cuda 70", false}, -- kész
	["sadlshit"] = {543, "Ford F-150", false},
	["sanchez"] = {468, "Sanchez", false},
	["sandking"] = {495, "Ford F-150 Raptor '17", false},
	["sentinel"] = {405, "Audi A8", false}, -- kész
	["solair"] = {458, "Lada 2102", false},
	["speeder"] = {452, "Wellcraft 38 Scarab KV", false},
	["stafford"] = {580, "Audi RS4 Avant", false}, -- 
	["stallion"] = {439, "Dodge Charger 69 R/T", false},
	["stretch"] = {409, "Lincoln Town Car", false},
	["sunrise"] = {550, "Mercedes-Benz e420 w210", false}, -- kész
	["supergt"] = {506, "McLaren P1", false}, -- kész
	--["tahoma"] = {566, "Peugeot 406", false},
	["taxi"] = {420, "BMW M5 e34", false}, -- kész
	--["trash"] = {408, "Trash", false},
	["tropic"] = {454, "Tropic", false},
	["turismo"] = {451, "Lamborghini Huracan", false}, -- kész
	["vincent"] = {540, "Subaru Impreza WRX STI", false}, -- kész
	["virgo"] = {491, "BMW M635 CSi e24", false}, -- kész
	["washing"] = {421, "BMW 7 Series F01", false}, -- kész
	["wayfarer"] = {586, "Harley Davidson Fat Boy", false},
	["willard"] = {529, "Seat Leon", false}, -- seat leon
	["windsor"] = {555, "Ferrari 250GTO", false}, -- kész
	["yosemite"] = {554, "Dodge Ram 3500 HD", false}, -- kész
	["zr350"] = {477, "Mazda RX-7", false}, -- kész
	["uranus"] = {558, "BMW M3 e46", false}, -- kész
	["sultan"] = {560, "Mitsubishi Lancer Evolution X", false}, -- kész
	["cement"] = {524, "Ikarus 260", false},
	["tampa"] = {419, "BMW M4 GTS", false},
	["romero"] = {442, "Mercedes-Benz ML Class 2013", false},
}

vehicleNames = {}

for k, v in pairs(availableMods) do
	local model = tonumber(v[1]) or getVehicleModelFromName(v[1])

	if model then
		vehicleNames[model] = v[2]
	end
end

_getVehicleNameFromModel = getVehicleNameFromModel
_getVehicleName = getVehicleName

function getVehicleNameFromModel(model)
	if vehicleNames[model] then
		return vehicleNames[model]
	end

	return _getVehicleNameFromModel(model)
end

function getVehicleName(vehicleElement)
	local model = getElementModel(vehicleElement)

	if vehicleNames[model] then
		return vehicleNames[model]
	end

	return _getVehicleName(vehicleElement)
end

function getVehicleNameList()
	local list = {}

	for k, v in pairs(availableMods) do
		table.insert(list, v[2])
	end

	return list
end