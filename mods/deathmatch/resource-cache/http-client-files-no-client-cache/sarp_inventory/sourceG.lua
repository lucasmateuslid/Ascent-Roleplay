local weightLimits = {}

defaultSettings = {
	slotLimit = 50,
	width = 10,
	slotBoxWidth = 36,
	slotBoxHeight = 36,
	weightLimit = {
		player = 20,
		vehicle = 100,
		object = 60
	},
	trashModels = {
		[1359] = true,
		[1439] = true
	},
	safeModel = 2332
}

sirenPos = {
	[445] = {-0.4,0.08, 0.75, 0, 0, 0}, -- M5
}

weaponModels = {
	[15] = {355, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- ak
	[16] = {356, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- m4
	[20] = {350, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- sawnedoff
	[18] = {358, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- sniper
	[11] = {348, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- deagle
	[14] = {353, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- mp5
	[21] = {351, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- spaz
	[19] = {349, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- shotgun
	[17] = {357, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- vadász

	-- Skines fegyverek
		-- AK-47
	[128] = {355, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Hello kitty ak
	[129] = {355, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Winter ak
	[130] = {355, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Camo ak
	[131] = {355, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Digit ak
	[132] = {355, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Golden1 ak
	[133] = {355, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Golden2 ak
	[134] = {355, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Sticker ak

	[172] = {356, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Camo M4
	[173] = {356, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Gold M4
	[174] = {356, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Hello M4
	[175] = {356, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Painted M4
	[176] = {356, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- Winter M4

		-- Kések
	[135] = {335, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[136] = {335, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[137] = {335, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[138] = {335, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[139] = {335, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[140] = {335, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},

		-- Deaglek
	[141] = {348, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[142] = {348, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[143] = {348, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},

		-- MP5
	[144] = {353, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[145] = {353, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[146] = {353, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[147] = {353, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},

		-- Sniper
	[148] = {358, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[149] = {358, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[185] = {358, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	[186] = {358, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},

    [182] = {349, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- shotgun
    [183] = {349, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- shotgun
    [184] = {349, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1}, -- shotgun

		--TEC
	--[150] = {372, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	--[151] = {372, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	--[152] = {372, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
	--[153] = {372, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0, scale = 1},
}

weaponPosition = {
	[30] = {6, -0.09, -0.1, 0.2, 10, 155, 95}, -- ak
	[31] = {5, 0.15, -0.1, 0.2, -10, 155, 90}, -- m4
	[26] = {5, 0.15, 0.06, 0.2, 0, 172, 90}, --sawnedoff
	[34] = {5, 0.15, -0.1, 0.2, -10, 155, 90}, -- sniper
	[24] = {14, 0.10, 0, 0, 0, 264, 90}, -- deagle
	[29] = {13, -0.07, 0.04, 0.06, 0, -90, 95}, -- mp5
	[27] = {6, -0.09, 0.02, 0.2, 10, 155, 95}, -- spaz
	[25] = {5, 0.15, -0.1, 0.2, 0, 155, 90}, -- shotgun
	[33] = {6, -0.09, -0.1, 0.2, 10, 155, 95}, -- vadász
	[4] = {14, 0.15, -0.10, 0.2, 0, 0, 90}, -- kések
	[24] = {14, 0.10, 0, 0, 0, 264, 90}, -- deagle
}

availableItems = {
	-- [ItemID] = {Név, Leírás, Súly, Stackelhető, Fegyver ID, Töltény item ID}
	[1] = {"Lakás kulcs", false, 0},
	[2] = {"Jármű kulcs", false, 0},

	[3] = {"5x9mm-es töltény", "Colt45, Desert 5x9mm-es töltény", 0.001, true},
	[4] = {"Kis gépfegyver töltények", "Kis gépfegyver töltények (UZI,TEC-9,MP5)", 0.001, true},
	[5] = {"AK47-es töltény", false, 0.001, true},
	[6] = {"M4-es gépfegyver töltény", false, 0.001, true},
	[7] = {"Vadászpuska töltény", "Hosszú Vadászpuska töltény", 0.001, true},
	[8] = {"Sörétes töltény", false, 0.001, true},

	[9] = {"Colt-45", "Egy CZ-75-ös.", 3, false, 22, 3},
	[10] = {"Hangtompítós Colt-45", "Egy CZ-75-ös hangtompítóval szerelve.", 3, false, 23, 3},
	[11] = {"Desert Eagle", false, 3, false, 24, 3},

	[12] = {"Micro UZI", "Egy Micro UZI pisztoly.", 3, false, 28, 4},
	[13] = {"TEC-9", "Egy TEC-9-es.", 3, false, 32, 4},
	[14] = {"MP5", "Egy MP5-ös.", 3, false, 29, 4},

	[15] = {"AK-47", "AK-47-es gépfegyver.", 3, false, 30, 5},
	[16] = {"M4", "M4-es gépfegyver.", 3, false, 31, 6},

	[17] = {"Vadászpuska", "Vadász puska a pontos és határozott lövéshez.", 3, false, 33, 7},
	[18] = {"Sniper", "Mesterlövész puska a pontos és határozott lövéshez.", 3, false, 34, 7},

	[19] = {"Sörétes puska", "Nagy kaliberű sörétes puska.", 3, false, 25, 8},
	[20] = {"Rövid csövű sörétes puska", "Nagy kaliberű sörétes puska levágott csővel.", 3, false, 26, 8},
	[21] = {"SPAZ-12 taktikai sörétes puska", "SPAZ-12 taktikai sörétes puska elit fegyver.", 3, false, 27, 8},

	[22] = {"Molotov koktél", false, 1, false, 18, 22},
	[23] = {"Gránát", false, 1, false, 16, 23},
	[24] = {"Könnygázgránát", false, 1, false, 17, 24},

	[25] = {"Festékszóró", "Egy festékpatronnal működő festékszóró.", 1, false, 41, 42},
	[26] = {"Könnygáz spray", "Tömegoszlatásra, önvédelemre kitalált, hatásos spray.", 1, false, 41, 43},
	[27] = {"Porral oltó", "Egy porral oltó, mely hatásos védelmet nyújt kisebb tüzek ellen.", 1, false, 42},
	[28] = {"Fényképezőgép", "Egy fényképezőgép mellyel megörökítheted a pillanatokat.", 1, false, 43, 44},

	[29] = {"Gumibot", false, 1, false, 3, 29},
	[30] = {"Golfütő", false, 1, false, 2, 30},
	[31] = {"Kés", false, 1, false, 4, 31},
	[32] = {"Baseball ütő", false, 1, false, 5, 32},
	[33] = {"Csákány", false, 1, false, 6, 33},
	[34] = {"Biliárd ütő", false, 1, false, 7, 34},
	[35] = {"Katana", false, 1, false, 8, 35},
	[36] = {"Láncfűrész", false, 1, false, 9, 36},

	[37] = {"Balta", false, 1, false, 10, 37},
	[38] = {"Dildo", false, 1, false, 11, 38},
	[39] = {"Vibrator", false, 1, false, 12, 39},
	[40] = {"Virág", false, 1, false, 14, 40},
	[41] = {"Járó bot", false, 1, false, 15, 41},

	[42] = {"Festék patron", false, 0.05, true},
	[43] = {"Könnygáz patron", false, 0.05, true},
	[44] = {"SD Kártya", "Kamerába való SD kártya", 0.005, true},

	[45] = {"Hamburger", "Egy guszta, jól megpakolt hamburger.", 0.8},
	[46] = {"Hot-dog", false, 0.8},
	[47] = {"Szendvics", false, 0.8},
	[48] = {"Taco", false, 0.8},
	[49] = {"Fánk", false, 0.8},
	[50] = {"Süti", false, 0.8},
	[51] = {"Puding", false, 0.8},

	[52] = {"Fanta", "Üdítő.", 0.8},
	[53] = {"Coca Cola", "Üdítő.", 0.8},
	[54] = {"PEPSI Cola", "Üdítő.", 0.8},
	[55] = {"7up", "Üdítő.", 0.8},
	[56] = {"Dr Pepper", "Üdítő.", 0.8},

	[57] = {"Red Bull", "Energia ital.", 0.8},
	[58] = {"Monster", "Energia ital.", 0.8},
	[59] = {"Burn", "Energia ital.", 0.8},

	[60] = {"Indigo H2O", "Ásványvíz.", 0.8},
	[61] = {"FIJI Water", "Ásványvíz.", 0.8},

	[62] = {"Bud Light", "Sör.", 0.8},
	[63] = {"Budweiser", "Sör.", 0.8},

	[64] = {"Spring 44", "Vodka.", 0.8},
	[65] = {"Hangar One", "Vodka.", 0.8},
	[66] = {"Tito’s", "Vodka.", 0.8},

	[67] = {"Buffalo Trace", "Whisky.", 0.8},
	[68] = {"Jim Beam", "Whisky.", 0.8},
	[69] = {"Jack Daniel's", "Whisky.", 0.8},

	[70] = {"Kávé", false, 0.8},

	[71] = {"Telefon", false, 0.05},
	[72] = {"Unused slot", false, 0.8},
	[73] = {"Telefon könyv", false, 0.8},
	[74] = {"Gáz maszk", false, 0.8},
	[75] = {"Fény rúd", false, 0.005, true},
	[76] = {"Faltörő kos", false, 0.8},
	[77] = {"Bilincs", false, 0.025, true},
	[78] = {"Bilincs kulcs", false, 0.025, true},
	[79] = {"Rádió", false, 0.8},
	[80] = {"Kötél", false, 0.8},
	[81] = {"Szonda", false, 0.8},
	[82] = {"Hi-Fi", false, 0.8},
	[83] = {"Sí maszk", false, 0.8},
	[84] = {"Benzin kanna", false, 0.8},
	[85] = {"Széf", "A lerakáshoz kattints rá jobb klikkel.", 0.8},
	[86] = {"Jelvény", false, 0.05},
	[87] = {"Azonosító", false, 0.8},
	[88] = {"Kendő", false, 0.8},
	[89] = {"GPS", false, 0.8},
	[90] = {"Elsősegély doboz", false, 0.8},
	[91] = {"Rohampajzs", false, 0.8},
	[92] = {"Hűtőszekrény", false, 0.8},
	[93] = {"Sisak", false, 0.8},
	[94] = {"Ajándék", false, 0},
	[95] = {"Pénzes zsák", false, 0.8},
	[96] = {"Kapu kulcs", false, 0},
	[97] = {"Cigaretta", false, 0.8},
	[98] = {"Egy doboz cigi", false, 0.8},
	[99] = {"Öngyújtó", false, 0.01},
	[100] = {"Befizetési Csekk", false, 0},
	[101] = {"Csekk tömb", false, 0.01},
	[102] = {"Kifizetési utalvány", false, 0},
	[103] = {"Üres kifizetési utalvány", false, 0},
	[104] = {"Üres befizetési csekl", false, 0},
	[105] = {"Gyógyszer", false, 0.01},
	[106] = {"Vitamin", false, 0.8},
	[107] = {"Defiblirátor", false, 0.8},
	[108] = {"Orvosi táska", false, 0.8},
	[109] = {"GPS", false, 0.8},
	[110] = {"Sokkoló", "Sokkoló pisztoly", 0.25, false, 24, -1},
	[111] = {"Jogosítvány", "Jogosítvány", 0},
	[112] = {"Személyigazolvány", "Személyi", 0},
	[113] = {"Vizsga záradék", "Vizsgának az eredményei papírra írva", 0},
	[114] = {"Megafon", false, 0.01},

	[115] = {"Szén", false, 0.25, true},
	[116] = {"Aranyrög", false, 0.75, true},
	[117] = {"Gyémánt", false, 0.5, true},

	[118] = {"Parkolási bírság", false, 0},
	[119] = {"Bírság", false, 0},
	[120] = {"Bírság tömb", false, 0.01},
	[121] = {"Parkolási bírság tömb", false, 0.01},

	[122] = {"Kötszer", "Kötszer a vérzés lassítására", 0.001, true},

	[123] = {"Feldolgozatlan Marihuana", false, 0.01},
	[124] = {"Feldolgozatlan Kokacserje", false, 0.01},
	[125] = {"Marihuána", false, 0.01},
	[126] = {"Kokain", false, 0.01},

	-- Új itemek
	[127] = {"Széfkulcs", false, 0},
	[128] = {"Hello Kitty AK-47"," Festett AK-47-es gépfegyver.", 3, false, 30, 5},
	[129] = {"Winter AK-47"," Festett AK-47-es gépfegyver.", 3, false, 30, 5},
	[130] = {"Camo AK-47"," Festett AK-47-es gépfegyver.", 3, false, 30, 5},
	[131] = {"Digit AK-47"," Festett AK-47-es gépfegyver.", 3, false, 30, 5},
	[132] = {"Golden1 AK-47"," Festett AK-47-es gépfegyver.", 3, false, 30, 5},
	[133] = {"Golden2 AK-47"," Festett AK-47-es gépfegyver.", 3, false, 30, 5},
	[134] = {"Sticker AK-47"," Festett AK-47-es gépfegyver.", 3, false, 30, 5},

	[135] = {"Digit Knife", "Digit camo mintás kés", 1, false, 4, 135},
	[136] = {"Rust Knife", "Rozsdás kés", 1, false, 4, 136},
	[137] = {"Carbon Knife", "Carbonból készült kés", 1, false, 4, 137},
	[138] = {"Tiger Knife", "Tigris mintás kés", 1, false, 4, 138},
	[139] = {"Spider Knife", "Spider camo kés", 1, false, 4, 139},
	[140] = {"Camo Knife", "Terep mintás kés", 1, false, 4, 140},

	[141] = {"Camo Deagle", "Terep mintás Desert Eagle pisztoly", 3, false, 24, 3},
	[142] = {"Golden Deagle", "Aramy mintás Desert Eagle pisztoly fegyver", 3, false, 24, 3},
	[143] = {"Hello Deagle", "Hello Kitty mintás Desert Eagle pisztoly fegyver", 3, false, 24, 3},

	[144] = {"Camo MP5", "Camo MP-5-ös.", 3, false, 29, 4},
	[145] = {"Golden MP5", "Gold MP-5-ös.", 3, false, 29, 4},
	[146] = {"Hotline Miami MP5", "Hotline Miami MP-5-ös.", 3, false, 29, 4},
	[147] = {"Winter MP5", "Winter MP-5-ös.", 3, false, 29, 4},

	[148] = {"Winter Sniper", "Camo sniper.", 3, false, 34, 7},
	[149] = {"Camo Sniper", "Winter Camo sniper.", 3, false, 34, 7},

	[150] = {"Bronz TEC-9", "Bronz TEC-9-es gépfegyver.", 3, false, 32, 4},
	[151] = {"Camo TEC-9", "Terep mintás TEC-9.", 3, false, 32, 4},
	[152] = {"Golden1 TEC-9", "Arany TEC-9-es gépfegyver.", 3, false, 32, 4},
	[153] = {"Winter TEC-9", "Winter style TEC-9.", 3, false, 32, 4},

	[154] = {"Bronz UZI", "Bronz UZI géppisztoly.", 3, false, 28, 4},
	[155] = {"Camo UZI", "Terepmintás UZI géppisztoly.", 3, false, 28, 4},
	[156] = {"Gold UZI", "Arany UZI géppisztoly.", 3, false, 28, 4},
	[157] = {"Winter UZI", "Téli terepmintás UZI géppisztoly.", 3, false, 28, 4},
	
	[158] = {"Fix kártya", "", 0, true},
	[159] = {"Tankoló kártya","", 0, true},
	[160] = {"Heal kártya", "", 0, true},
	
	[161] = {"Colt mesterkönyv", "Könyv", 1, true},
	[162] = {"Hangtompítós Colt mesterkönyv", "Könyv", 1, true},
	[163] = {"Desert Eagle mesterkönyv", "Könyv", 1, true},
	[164] = {"TEC-9 mesterkönyv", "Könyv", 1, true},
	[165] = {"MP-5 mesterkönyv", "Könyv", 1, true},
	[166] = {"AK-47 mesterkönyv", "Könyv", 1, true},
	[167] = {"M4 mesterkönyv", "Könyv", 1, true},
	[168] = {"Vadászpuska mesterkönyv", "Könyv", 1, true},
	[169] = {"Shotgun mesterkönyv", "Könyv", 1, true},
	[170] = {"Taktikai shotgun mesterkönyv", "Könyv", 1, true},
	[171] = {"Lefűrészelt mesterkönyv", "Könyv", 1, true},

	[172] = {"Camo M4", "M4-es gépfegyver.", 3, false, 31, 6},
	[173] = {"Gold M4", "M4-es gépfegyver.", 3, false, 31, 6},
	[174] = {"Hello Kitty M4", "M4-es gépfegyver.", 3, false, 31, 6},
	[175] = {"Painted M4", "M4-es gépfegyver.", 3, false, 31, 6},
	[176] = {"Winter M4", "M4-es gépfegyver.", 3, false, 31, 6},
	
	[177] = {"Kis petárda", "petárda", 0, true},
	[178] = {"Nagy petárda", "petárda", 0, true},
	
	[179] = {"Villogó", "sziréna", 0, false},
	[180] = {"Flex", "Szerszám", 2, false},
	[181] = {"Pénzkazetta", false, 2},

    [182] = {"Camo Sörétes puska", "Nagy kaliberű sörétes puska.", 3, false, 25, 8},
    [183] = {"Gold Sörétes puska", "Nagy kaliberű sörétes puska.", 3, false, 25, 8},
    [184] = {"Rust Sörétes puska", "Nagy kaliberű sörétes puska.", 3, false, 25, 8},

    [185] = {"Gold Sniper", "Winter Camo sniper.", 3, false, 34, 7},
    [186] = {"Hello Kitty Sniper", "Winter Camo sniper.", 3, false, 34, 7},
    [187] = {"Minigun", "Baszó noki fegyver", 0, false, 38, 6},
}

winterBox = {
	[1] = {10, "Hangtompítós CZ-75", 20},
	[2] = {11, "H&K USP 45", 40},
	[3] = {18, "Távcsöves Springfield M-1903", 40},
	[4] = {35, "Katana", 20},
	[5] = {46, "Hot-dog", 80},
	[6] = {58, "Monster", 80},
	[7] = {59, "Burn", 80},
	[8] = {133, "Golden2 AK-47", 20},
	[9] = {129, "Winter AK-47", 20},
	[10] = {131, "Digit AK-47", 20},
	[11] = {141, "Camo Deagle", 20},
	[12] = {140, "Camo Knife", 20},
	[13] = {142, "Golden Deagle", 20},
	[14] = {145, "Golden MP5", 20},
	[15] = {148, "Winter Sniper", 20},
	[16] = {158, "Fix kártya", 50},
	[17] = {159, "Tankoló kártya", 50},
	[18] = {160, "Heal kártya", 50},
	[19] = {53, "Coca Cola", 80},
	[20] = {50, "Süti", 80},
}

function isKeyItem(itemId)
	return itemId <= 2 or itemId == 96 or itemId == 127
end

function isPaperItem(itemId)
	return (itemId >= 100 and itemId <= 104) or (itemId >= 111 and itemId <= 113) or (itemId >= 118 and itemId <= 121)
end

function isSpecialItem(itemId)
	return (itemId >= 45 and itemId <= 70) or itemId == 97 or itemId == 98
end

function isFoodItem(itemId)
	return itemId >= 45 and itemId <= 51
end

function isDrinkItem(itemId)
	return itemId >= 52 and itemId <= 70
end

function getFoodItems()
	local items = {}

	for i = 1, #availableItems do
		if isFoodItem(i) then
			table.insert(items, i)
		end
	end

	return items
end

function getDrinkItems()
	local items = {}

	for i = 1, #availableItems do
		if isDrinkItem(i) then
			table.insert(items, i)
		end
	end

	return items
end

function isPhoneItem(itemId)
	return itemId == 71 or itemId == 72
end

specialItemUsage = {
	[97] = 5,
	[98] = 2
}

for i = 45, 70 do
	if i <= 51 then
		specialItemUsage[i] = 15
	else
		specialItemUsage[i] = 5
	end
end

perishableItems = {
    --[66] = 270 -- 4 és fél óra (270 perc)
    [45] = 300,
    [46] = 300,
    [47] = 300,
    [48] = 300,
    [49] = 300,
    [50] = 300,
    [51] = 300,
    [105] = 480, --8 óra, gyógyszer
    [106] = 480, --8 óra, vitamin
    [118] = 2880, -- parkolási bírság
    [119] = 2880, -- bírság
}

perishableEvent = {
	[118] = "ticketPerishableEvent",
	[119] = "ticketPerishableEvent2"
}

function getItemList()
	return availableItems
end

function getItemInfoForShop(itemId)
	return getItemName(itemId), getItemDescription(itemId), getItemWeight(itemId)
end

function getItemNameList()
	local nameList = {}

	for i = 1, #availableItems do
		nameList[i] = getItemName(i)
	end

	return nameList
end

function getItemDescriptionList()
	local descriptionList = {}

	for i = 1, #availableItems do
		descriptionList[i] = getItemDescription(i)
	end

	return descriptionList
end

function getItemName(itemId)
	if availableItems[itemId] then
		return availableItems[itemId][1]
	end
	return false
end

function getItemDescription(itemId)
	if availableItems[itemId] then
		return availableItems[itemId][2]
	end
	return false
end

function getItemWeight(itemId)
	if availableItems[itemId] then
		return availableItems[itemId][3]
	end
	return false
end

function isItemStackable(itemId)
	if availableItems[itemId] then
		return availableItems[itemId][4]
	end
	return false
end

function getItemWeaponID(itemId)
	if availableItems[itemId] then
		return availableItems[itemId][5] or 0
	end
	return false
end

function getItemAmmoID(itemId)
	if availableItems[itemId] then
		return availableItems[itemId][6]
	end
	return false
end

function isWeaponItem(itemId)
	if availableItems[itemId] and getItemWeaponID(itemId) > 0 then
		return true
	end
	return false
end

function isAmmoItem(itemId)
	return (itemId >= 3 and itemId <= 8) or (itemId >= 42 and itemId <= 44)
end

local nonStackableItems = {}

for i = 1, #availableItems do
	if not isItemStackable(i) then
		nonStackableItems[i] = true
	end
end

function getNonStackableItems()
	return nonStackableItems
end

disabledVehicleTypes = {
	["BMX"] = true,
	["Train"] = true,
	["Trailer"] = true
}

function getWeightLimit(elementType, element)
	if element and getElementType(element) == "vehicle" and disabledVehicleTypes[getVehicleType(element)] then
		return 0
	end

	if element and getElementType(element) == "vehicle" then
		if getVehicleType(element) == "Bike" or getVehicleType(element) == "Quad" then
			return 15
		end
	end

	return weightLimits[getElementModel(element)] or defaultSettings.weightLimit[elementType]
end

function isTrashModel(model)
	if defaultSettings.trashModels[model] then
		return true
	end

	return false
end

function isSafeModel(model)
	if model == defaultSettings.safeModel then
		return true
	end

	return false
end

function getElementDatabaseId(element, elementType)
	local elementType = elementType or getElementType(element)

	if elementType == "player" then
		return getElementData(element, "char.ID")
	elseif elementType == "vehicle" then
		return getElementData(element, "vehicle.dbID")
	elseif elementType == "object" then
		if isSafeModel(getElementModel(element)) then
			return getElementData(element, "safeId")
		end
	end
end