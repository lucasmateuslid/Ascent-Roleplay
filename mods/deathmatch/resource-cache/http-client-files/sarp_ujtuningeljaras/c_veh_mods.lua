local screen = {guiGetScreenSize()}
local pTimer = {}
local toltve = 0
local showloading = false
local betoltendoObjektek = {
	{"elegy",562}, -- skyline offos
	{"blade",536},
	{"flash",565},
	{"jester",559},
	{"remingtn",534},
	{"savanna",567},
	{"slamvan",535},
	{"stratum",561},--nagy kocsa
	{"sultan",560},--evo
	{"tornado",576},
	{"uranus",558},--offos bmw

	{"bbb_lr_slv1",1109},
	{"exh_a_f",1046},
	{"exh_a_j",1065},
	{"exh_a_l",1034},
	{"exh_a_s",1028},
	{"exh_a_st",1064},
	{"exh_a_u",1092},
	{"exh_c_f",1045},
	{"exh_c_j",1066},
	{"exh_c_l",1037},
	{"exh_c_s",1029},
	{"exh_c_st",1059},
	{"exh_c_u",1089},
	{"exh_lr_bl1",1104},
	{"exh_lr_bl2",1105},
	{"exh_lr_rem1",1126},
	{"exh_lr_rem2",1127},
	{"exh_lr_slv1",1113},
	{"exh_lr_slv2",1114},
	{"exh_lr_sv1",1129},
	{"exh_lr_sv2",1132},
	{"exh_lr_t1",1136},
	{"exh_lr_t2",1135},

	{"fbb_lr_slv1",1115},
	{"fbb_lr_slv2",1116},
	{"fbmp_a_f",1153},
	{"fbmp_a_j",1160},
	{"fbmp_a_l",1171},
	{"fbmp_a_s",1169},
	{"fbmp_a_st",1155},
	{"fbmp_a_u",1166},
	{"fbmp_c_f",1152},
	{"fbmp_c_j",1173},
	{"fbmp_c_l",1172},
	{"fbmp_c_s",1170},
	{"fbmp_c_st",1157},
	{"fbmp_c_u",1165},
	{"fbmp_lr_bl1",1182},
	{"fbmp_lr_bl2",1181},
	{"fbmp_lr_rem1",1179},
	{"fbmp_lr_rem2",1185},
	{"fbmp_lr_slv1",1117},
	{"fbmp_lr_sv1",1189},
	{"fbmp_lr_sv2",1188},
	{"fbmp_lr_t1",1191},
	{"fbmp_lr_t2",1190},

	{"misc_c_lr_rem1",1100},
	{"misc_c_lr_rem2",1123},
	{"misc_c_lr_rem3",1125},

	{"rbmp_a_f",1150},
	{"rbmp_a_j",1159},
	{"rbmp_a_l",1149},
	{"rbmp_a_s",1141},
	{"rbmp_a_st",1154},
	{"rbmp_a_u",1168},
	{"rbmp_c_f",1151},
	{"rbmp_c_j",1161},
	{"rbmp_c_l",1148},
	{"rbmp_c_s",1140},
	{"rbmp_c_st",1156},
	{"rbmp_c_u",1167},
	{"rbmp_lr_bl1",1184},
	{"rbmp_lr_rem1",1180},
	{"rbmp_lr_rem2",1178},
	{"rbmp_lr_sv1",1187},
	{"rbmp_lr_sv2",1186},
	{"rbmp_lr_t1",1192},
	{"rbmp_lr_t2",1193},

	{"rf_a_f",1054},
	{"rf_a_j",1067},
	{"rf_a_s",1032},
	{"rf_a_st",1055},
	{"rf_a_u",1088},
	{"rf_c_f",1053},
	{"rf_c_j",1068},
	{"rf_c_s",1033},
	{"rf_c_st",1061},
	{"rf_c_u",1091},
	{"rf_lr_sv1",1130},
	{"rf_lr_sv2",1131},

	{"spl_a_f_r",1049},
	{"spl_a_j_b",1162},
	{"spl_a_l_b",1147},
	{"spl_a_s_b",1138},
	{"spl_a_st_r",1058},
	{"spl_a_u_b",1164},
	{"spl_c_f_r",1050},
	{"spl_c_j_b",1158},
	{"spl_c_l_b",1146},
	{"spl_c_s_b",1139},
	{"spl_c_st_r",1060},
	{"spl_c_u_b",1163},

	{"wg_l_a_f",1047},
	{"wg_l_a_j",1069},
	{"wg_L_a_l",1036},
	{"wg_l_a_s",1026},
	{"wg_l_a_st",1056},
	{"wg_l_a_u",1090},
	{"wg_l_c_f",1048},
	{"wg_l_c_j",1070},
	{"wg_l_c_l",1039},
	{"wg_l_c_s",1031},
	{"wg_l_c_st",1057},
	{"wg_l_c_u",1093},
	{"wg_l_lr_rem1",1122},
	{"wg_l_lr_rem2",1106},
	{"wg_l_lr_sv",1133},
	{"wg_l_lr_t1",1134},
	{"wg_r_a_f",1051},
	{"wg_r_a_j",1071},
	{"wg_r_a_l",1040},
	{"wg_r_a_s",1027},
	{"wg_r_a_st",1062},
	{"wg_r_a_u",1094},
	{"wg_r_c_f",1052},
	{"wg_r_c_j",1072},
	{"wg_r_c_l",1041},
	{"wg_r_c_s",1030},
	{"wg_r_c_st",1063},
	{"wg_r_c_u",1095},
	{"wg_r_lr_rem1",1101},
	{"wg_r_lr_rem2",1124},
	{"wg_r_lr_sv",1102},
	{"wg_r_lr_t1",1137},


}

function startLoading(s)
	if s then
				for i,c in ipairs(betoltendoObjektek) do
					if tostring(i) ~= tostring(c) then
						ChangeObjectModel(c[1],c[2],c[3])
					end
				end
	end
end

function ChangeObjectModel (filename,id)
	if id and filename then
		if fileExists(filename..".txd") then
			txd = engineLoadTXD( filename..".txd", true)
			engineImportTXD( txd, id )
		end
		if fileExists(filename..".dff") then
			dff = engineLoadDFF( filename..".dff", 0 )
			engineReplaceModel( dff, id )
		end
		if fileExists(filename..".col") then
			col = engineLoadCOL( filename..".col" )
			engineReplaceCOL( col, id )
		end
		engineSetModelLODDistance(id,500)
	end
end


function load()
	startLoading(true)
end
addEventHandler("onClientResourceStart",getResourceRootElement(),load)


function roundedRectangle(x, y, w, h, borderColor, bgColor, postGUI)
	if (x and y and w and h) then
		if (not borderColor) then
			borderColor = tocolor(0, 0, 0, 200);
		end

		if (not bgColor) then
			bgColor = borderColor;
		end

		--> Background
		dxDrawRectangle(x, y, w, h, bgColor, postGUI);

		--> Border
		dxDrawRectangle(x + 2, y - 1, w - 4, 1, borderColor, postGUI); -- top
		dxDrawRectangle(x + 2, y + h, w - 4, 1, borderColor, postGUI); -- bottom
		dxDrawRectangle(x - 1, y + 2, 1, h - 4, borderColor, postGUI); -- left
		dxDrawRectangle(x + w, y + 2, 1, h - 4, borderColor, postGUI); -- right
	end
end
