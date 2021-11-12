availableTuningMarkers = {
	{1041.2674560547, -898.64141845703, 42.475372314453, 0},
	{1056.2199707031, -896.99841308594, 43.049968719482, 0},
}

tuningMenu = {
	[1] = {
		["categoryName"] = "Teljesítmény",
		["subMenu"] = {
			[1] = {
				["categoryName"] = "Motor",
				["cameraSettings"] = {"bonnet_dummy", 110, 15, 6, true},
				["upgradeData"] = "engine",
				["subMenu"] = {
					[1] = {
						 ["categoryName"] = "Gyári",
						 ["tuningPrice"] = 0,
						 ["tuningData"] = {{"engineAcceleration", 0}, {"maxVelocity", 0}},
					},
					[2] = {
						 ["categoryName"] = "Alap csomag",
						 ["tuningPrice"] = 0,
						 ["tuningData"] = {{"engineAcceleration", 1.2}, {"maxVelocity", 19}},
					},
					[3] = {
						 ["categoryName"] = "Profi csomag",
						 ["tuningPrice"] = 0,
						 ["tuningData"] = {{"engineAcceleration", 1.8}, {"maxVelocity", 28.5}},
					},
					[4] = {
						 ["categoryName"] = "Verseny csomag",
						 ["tuningPrice"] = 0,
						 ["tuningData"] = {{"engineAcceleration", 2.4}, {"maxVelocity", 38}}
					},
					[5] = {
						 ["categoryName"] = "Venom csomag",
						 ["tuningPrice"] = 0,
						 ["tuningData"] = {{"engineAcceleration", 3}, {"maxVelocity", 47.5}}
					},
				},
			},
			[2] = {
				["categoryName"] = "Turbó",
				["cameraSettings"] = {"bonnet_dummy", 110, 15, 6, true},
				["upgradeData"] = "turbo",
				["subMenu"] = {
					[1] = {
                        ["categoryName"] = "Gyári",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"engineInertia", 0}}
                    },
					[2] = {
                        ["categoryName"] = "Alap csomag",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"engineInertia", 1.2}}
                    },
					[3] = {
                        ["categoryName"] = "Profi csomag",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"engineInertia", 1.8}}
                    },
					[4] = {
                        ["categoryName"] = "Verseny csomag",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"engineInertia", 2.4}}
                    },
					[5] = {
                        ["categoryName"] = "Venom csomag",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"engineInertia", 3}}
                    },
				},
			},
			[3] = {
				["categoryName"] = "Ecu",
				["cameraSettings"] = {"bonnet_dummy", 110, 15, 6, true},
				["upgradeData"] = "ecu",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Gyári",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", 0}},
					},
					[2] = {
						["categoryName"] = "Alap csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -14}},
					},
					[3] = {
						["categoryName"] = "Profi csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -16}},
					},
					[4] = {
						["categoryName"] = "Verseny csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -18}},
					},
					[5] = {
						["categoryName"] = "Venom csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -20}},
					},
				},
			},
			[4] = {
				["categoryName"] = "Váltó",
				["cameraSettings"] = {"bonnet_dummy", 110, 15, 6, true},
				["upgradeData"] = "valto",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Gyári",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", 0}},
					},
					[2] = {
						["categoryName"] = "Alap csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -12}},
					},
					[3] = {
						["categoryName"] = "Profi csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -18}},
					},
					[4] = {
						["categoryName"] = "Verseny csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -24}},
					},
					[5] = {
						["categoryName"] = "Venom csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -30}},
					},
				},				
			},
			[5] = {
				["categoryName"] = "Felfüggesztés",
				["cameraSettings"] = {"bonnet_dummy", 110, 15, 6, true},
				["upgradeData"] = "felfugg",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Gyári",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", 0}},
					},
					[2] = {
						["categoryName"] = "Alap csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -10}},
					},
					[3] = {
						["categoryName"] = "Profi csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -20}},
					},
					[4] = {
						["categoryName"] = "Verseny csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -30}},
					},
					[5] = {
						["categoryName"] = "Venom csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"engineInertia", -40}},
					},
				}				
			},
			[6] = {
				["categoryName"] = "Fékek",
				["cameraSettings"] = {"wheel_rf_dummy", 35, 5, 2, true},
				["upgradeData"] = "brakes",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Gyári",
						["tuningPrice"] = 0,
						["tuningData"] = {{"brakeDeceleration", 0}, {"brakeBias", 0}},
					},
					[2] = {
						["categoryName"] = "Alap csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"brakeDeceleration", 0.10}, {"brakeBias", 0.5}},
					},
					[3] = {
						["categoryName"] = "Profi csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"brakeDeceleration", 0.15}, {"brakeBias", 0.18}},
					},
					[4] = {
						["categoryName"] = "Verseny csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"brakeDeceleration", 0.24}, {"brakeBias", 0.28}},
					},
					[5] = {
						["categoryName"] = "Venom csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"brakeDeceleration", 0.34}, {"brakeBias", 0.38}},
					},
				},
			},
			[7] = {
				["categoryName"] = "Kerekek",
				["cameraSettings"] = {"wheel_rb_dummy", 60, 10, 4},
				["upgradeData"] = "tires",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Gyári",
						["tuningPrice"] = 0,
						["tuningData"] = {{"tractionMultiplier", 0}, {"tractionLoss", 0}},
					},
					[2] = {
						["categoryName"] = "Alap csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"tractionMultiplier", 0.10}, {"tractionLoss", 0.04}},
					},
					[3] = {
						["categoryName"] = "Profi csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"tractionMultiplier", 0.13}, {"tractionLoss", 0.07}},
					},
					[4] = {
						["categoryName"] = "Verseny csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"tractionMultiplier", 0.18}, {"tractionLoss", 0.09}},
					},
					[5] = {
						["categoryName"] = "Venom csomag",
						["tuningPrice"] = 0,
						["tuningData"] = {{"tractionMultiplier", 0.23}, {"tractionLoss", 0.11}},
					},
				},
			},
			[8] = {
				["categoryName"] = "Súlycsökkentés",
				["upgradeData"] = "weightreduction",
				["subMenu"] = {
					[1] = {
                        ["categoryName"] = "Gyári",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"mass", 0}},
                    },
					[2] = {
                        ["categoryName"] = "Alap csomag",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"mass", -20}},
                    },
					[3] = {
                        ["categoryName"] = "Profi csomag",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"mass", -50}},
                    },
					[4] = {
                        ["categoryName"] = "Verseny csomag",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"mass", -100}},
                    },
                    [5] = {
                        ["categoryName"] = "Venom csomag",
                        ["tuningPrice"] = 0,
                        ["tuningData"] = {{"mass", -150}},
                    }
				}
			},			
		},
	},
	[2] = {
		["categoryName"] = "Optika",
		["availableUpgrades"] = {},
		["subMenu"] = {
			[1] = {
				["categoryName"] = "Első lökhárító",
				["upgradeSlot"] = 14,
				["tuningPrice"] = 0,
				["cameraSettings"] = {"bump_front_dummy", 130, 10, 6},
			},
			[2] = {
				["categoryName"] = "Hátsó lökhárító",
				["upgradeSlot"] = 15,
				["tuningPrice"] = 0,
				["cameraSettings"] = {"door_lf_dummy", -65, 3, 8},
			},
			[3] = {
				["categoryName"] = "Küszöb",
				["upgradeSlot"] = 3,
				["tuningPrice"] = 0,
				["cameraSettings"] = {"ug_wing_right", 65, 3, 4},
			},
			[4] = {
				["categoryName"] = "Motorháztető",
				["upgradeSlot"] = 0,
				["tuningPrice"] = 0,
			},
			[5] = {
				["categoryName"] = "Tetőlégterelő",
				["upgradeSlot"] = 7,
				["tuningPrice"] = 0,
			},	
			[6] = {
				["categoryName"] = "Kipufogó",
				["upgradeSlot"] = 13,
				["tuningPrice"] = 0,
				["cameraSettings"] = {"door_lf_dummy", -65, 3, 8},
			},
			[7] = {
				["categoryName"] = "Légterelő",
				["upgradeSlot"] = 2,
				["tuningPrice"] = 0,
				["cameraSettings"] = {"boot_dummy", -65, 3, 8},
			},
			[8] = {
				["categoryName"] = "Kerekek",
				["upgradeSlot"] = 12,
				["tuningPrice"] = 0,
				["cameraSettings"] = {"wheel_rf_dummy", 20, 4, 3},
			},
			[9] = {
				["categoryName"] = "Hidraulika",
				["upgradeSlot"] = 9,
				["tuningPrice"] = 0,
			},				
		},
	},
	[3] = {
		["categoryName"] = "Fényezés",
		["subMenu"] = {
			[1] = {["categoryName"] = "Jármű szín", ["tuningPrice"] = 4000},
			[2] = {["categoryName"] = "Kerék szín", ["tuningPrice"] = 4000},
			[3] = {["categoryName"] = "Belső szín", ["tuningPrice"] = 4000},	
			[4] = {["categoryName"] = "Izzó szín", ["tuningPrice"] = 4000},	
		},
	},
	[4] = {
		["categoryName"] = "Extrák",
		["subMenu"] = {
			[1] = {
				["categoryName"] = "Első kerék szélessége",
				["cameraSettings"] = {"bump_front_dummy", 105, 5, 5, true},
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Extra keskeny",
						["tuningPrice"] = 0,
						["tuningData"] = "verynarrow",
					},
					[2] = {
						["categoryName"] = "Keskeny",
						["tuningPrice"] = 0,
						["tuningData"] = "narrow",
					},
					[3] = {
						["categoryName"] = "Alap",
						["tuningPrice"] = 0,
						["tuningData"] = "default",
					},
					[4] = {
						["categoryName"] = "Széles",
						["tuningPrice"] = 0,
						["tuningData"] = "wide",
					},
					[5] = {
						["categoryName"] = "Extra széles",
						["tuningPrice"] = 0,
						["tuningData"] = "verywide",
					},
				},
			},
			[2] = {
				["categoryName"] = "Hátsó kerék szélessége",
				["cameraSettings"] = {"bump_rear_dummy", -90, 5, 5, true},
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Extra keskeny",
						["tuningPrice"] = 0,
						["tuningData"] = "verynarrow",
					},
					[2] = {
						["categoryName"] = "Keskeny",
						["tuningPrice"] = 0,
						["tuningData"] = "narrow",
					},
					[3] = {
						["categoryName"] = "Alap",
						["tuningPrice"] = 0,
						["tuningData"] = "default",
					},
					[4] = {
						["categoryName"] = "Széles",
						["tuningPrice"] = 0,
						["tuningData"] = "wide",
					},
					[5] = {
						["categoryName"] = "Extra széles",
						["tuningPrice"] = 0,
						["tuningData"] = "verywide",
					},
				},
			},
			[3] = {
				["categoryName"] = "Meghajtás",
				["propertyName"] = "driveType",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Elsőkerék (FWD)",
						["tuningPrice"] = 0,
						["tuningData"] = "fwd",
					},
					[2] = {
						["categoryName"] = "Összkerék (AWD)",
						["tuningPrice"] = 0,
						["tuningData"] = "awd",
					},
					[3] = {
						["categoryName"] = "Hátsókerék (RWD)",
						["tuningPrice"] = 0,
						["tuningData"] = "rwd",
					},
				},
			},
			[4] = {
				["categoryName"] = "Variáns",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Gyári",
						["tuningPrice"] = 0,
						["tuningData"] = 255
					},
					[2] = {
						["categoryName"] = "Variáns 1",
						["tuningPrice"] = 0,
						["tuningData"] = 0
					},
					[3] = {
						["categoryName"] = "Variáns 2",
						["tuningPrice"] = 0,
						["tuningData"] = 1
					},
					[4] = {
						["categoryName"] = "Variáns 3",
						["tuningPrice"] = 0,
						["tuningData"] = 2
					},
					[5] = {
						["categoryName"] = "Variáns 4",
						["tuningPrice"] = 0,
						["tuningData"] = 3
					},
					[6] = {
						["categoryName"] = "Variáns 5",
						["tuningPrice"] = 0,
						["tuningData"] = 4
					},
					[7] = {
						["categoryName"] = "Variáns 6",
						["tuningPrice"] = 0,
						["tuningData"] = 5
					},
					[8] = {
						["categoryName"] = "Variáns 8",
						["tuningPrice"] = 0,
						["tuningData"] = 6
					},
				},
			},
			[5] = {
				["categoryName"] = "LSD ajtó",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Kiszerel",
						["tuningPrice"] = 0,
						["tuningData"] = false,
					},
					[2] = {
						["categoryName"]  = "Beszerel",
						["tuningPrice"] = 1500,
						["tuningData"] = true,
					},
				},
			},
			[6] = {
				["categoryName"] = "Paintjob",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Nincs",
						["tuningPrice"] = 0,
						["tuningData"] = 0,
					},
				},
			},
			[7] = {
				["categoryName"] = "Fordulási szög",
				["propertyName"] = "steeringLock",
				["subMenu"] = {
					[1] = {
						["categoryName"] = "Alap",
						["tuningPrice"] = 0,
						["tuningData"] = false,
					},
					[2] = {
						["categoryName"] = "30°",
						["tuningPrice"] = 0,
						["tuningData"] = {{"steeringLock", 10}},
					},
					[3] = {
						["categoryName"] = "40°",
						["tuningPrice"] = 0,
						["tuningData"] = {{"steeringLock", 20}},
					},
					[4] = {
						["categoryName"] = "50°",
						["tuningPrice"] = 0,
						["tuningData"] = {{"steeringLock", 30}},
					},
					[5] = {
						["categoryName"] = "60°",
						["tuningPrice"] = 0,
						["tuningData"] = {{"steeringLock", 60}},
					},
				},
			},
		},
	},
}

function getVehicleHandlingProperty ( element, property )

    if isElement ( element ) and getElementType ( element ) == "vehicle" and type ( property ) == "string" then 

        local handlingTable = getVehicleHandling ( element )

        local value = handlingTable[property] 

        

        if value then 

            return value 

        end

    end

    

    return false 

end