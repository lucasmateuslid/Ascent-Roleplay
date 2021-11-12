handlingData = {
    --[[
    [modelid] = {
        [property] = value,

        ["tuningFlags"] = {
            ["tuningName"] = {
                [level] = {
                    --additional flags
                    [property] = +value,
                },

                [maxLevel] = maxLevel,
            },
        },
    }
    ]]

    [560] = {
        ["mass"] = 1950,
        ["turnMass"] = 4350,
        ["dragCoeff"] = 1,5,
        ["centerOfMass"] = {0.0, 0.1, -0.15},
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 1.27,
        ["tractionLoss"] = 0.54,
        ["tractionBias"] = 0.46,
        ["numberOfGears"] = 5,
        ["maxVelocity"] = 252.5,
        ["engineAcceleration"] = 47,
        ["engineInertia"] = 90,
        ["driveType"] = "awd",
        ["engineType"] = "petrol",
        ["brakeDeceleration"] = 170,
        ["brakeBias"] = 0.50,
        ["ABS"] = true,
        ["steeringLock"] = 30,
        ["suspensionForceLevel"] = 0.8,
        ["suspensionDamping"] = 40,
        ["suspensionHighSpeedDamping"] = 1,
        ["suspensionUpperLimit"] = 0.29,
        ["suspensionLowerLimit"] = -0.2,
        ["suspensionFrontRearBias"] = 0.53,
        ["suspensionAntiDiveMultiplier"] = 0.3,
        ["seatOffsetDistance"] = 0.2,
        ["collisionDamageMultiplier"] = 0.4,
        ["modelFlags"] = 0x2000,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }

   },

    	-- m5 e46
	[558] = {
		["mass"] = 1600,
		["turnMass"] = 3000,
		["dragCoeff"] = 1.8,
		["centerOfMass"] = {0, 0.15, -0.3},
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.28,
		["tractionLoss"] = 0.9,
		["tractionBias"] = 0.497,
		["numberOfGears"] = 5,
		["maxVelocity"] = 215,
		["engineAcceleration"] = 23,
		["engineInertia"] = 40,
		["driveType"] = "rwd", 
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = false,
		["steeringLock"] = 35,
		["monetary"] = 25000,
		["modelFlags"] = 0x40000001,
		["handlingFlags"] = 0x10308803,
		["headLight"] = 0,
		["tailLight"] = 1,
		["animGroup"] = 0,
		["suspensionUpperLimit"] = 0.20,
		["suspensionLowerLimit"] = -0.08,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	-- mazda rx7
	[477] = {
		["maxVelocity"] = 225,
		["engineAcceleration"] = 21,
		["engineInertia"] = 46,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 390,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.58,
		["tractionLoss"] = 0.93,
		["tractionBias"] = 0.36,
		["centerOfMass"] = {0.0, -0.3, -0.3},
		["suspensionDamping"] = 0.2,
		["suspensionForceLevel"] = 0.75,
		["mass"] = 1550,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	-- dodge ram
	[554] = {
		["maxVelocity"] = 98,
		["engineAcceleration"] = 16,
		["engineInertia"] = 50,
		["engineType"] = "petrol",
		["dragCoeff"] = 2,
		["brakeDeceleration"] = 500,
		["ABS"] = true,
		["steeringLock"] = 35,
		["driveType"] = "rwd",
		["tractionMultiplier"] = 0.9,
		["suspensionForceLevel"] = 2.5,
		["centerOfMass"] = {0, -0.75, -0.3},
		["tractionLoss"] = 0.8,
		["tractionBias"] = 0.5,
		["suspensionDamping"] = 0.75,
		["suspensionUpperLimit"] = 0.55,
		["suspensionLowerLimit"] = -0.10,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
 	},

    	-- ferrari gto
	[555] = {
		["maxVelocity"] = 135,
		["engineAcceleration"] = 17,
		["engineInertia"] = 45,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 0.98,
		["tractionLoss"] = 0.65,
		["tractionBias"] = 0.48,
		["dragCoeff"] = 1.5,
		["suspensionDamping"] = 0.5,
		["turnMass"] = 2500,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	-- BMW 7 series
	[421] = {
		["maxVelocity"] = 112,
		["engineAcceleration"] = 11,
		["engineInertia"] = 40,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 480,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 0.96,
		["tractionLoss"] = 0.87,
		["tractionBias"] = 0.5,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	-- BMW M635 CSi e24 (nem biztos)
	 [491] = {
		["maxVelocity"] = 192,
		["engineAcceleration"] = 17,
		["engineInertia"] = 46,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 390,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.51,
		["tractionLoss"] = 0.93,
		["tractionBias"] = 0.36,
		["centerOfMass"] = {0.0, -0.3, -0.3},
		["suspensionDamping"] = 0.2,
		["suspensionForceLevel"] = 0.75,
		["mass"] = 1550,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

    	-- lambo
	[451] = {
		["maxVelocity"] = 282,
		["engineAcceleration"] = 35,
		["engineInertia"] = 25,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 390.0,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 30,
		["tractionMultiplier"] = 1.51,
		["tractionLoss"] = 0.93,
		["tractionBias"] = 0.36,
		["centerOfMass"] = {0.0, -0.3, -0.3},
		["suspensionDamping"] = 0.2,
		["suspensionForceLevel"] = 0.75,
		["mass"] = 1550,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},
	
	-- e34
	[420] = {
		["mass"] = 1200,
		["turnMass"] = 2000,
		["dragCoeff"] = 1.5,
		["centerOfMass"] = {0, 0, -0.05},
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.1,
		["tractionLoss"] = 0.75,
		["tractionBias"] = 0.49,
		["numberOfGears"] = 5,
		["maxVelocity"] = 136,
		["engineAcceleration"] = 24,
		["engineInertia"] = 40,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 30,
		["ABS"] = true,
		["steeringLock"] = 35,
		["suspensionForceLevel"] = 2,
		["suspensionDamping"] = 0.5,
		["suspensionHighSpeedDamping"] = 0.1,
		["suspensionUpperLimit"] = 0.25,
		["suspensionLowerLimit"] = -0.15,
		["suspensionFrontRearBias"] = 0.5,
		["suspensionAntiDiveMultiplier"] = 0,
		["seatOffsetDistance"] = 0.2,
		["collisionDamageMultiplier"] = 0.56,
		["modelFlags"] = 0x40040040,
		["handlingFlags"] = 0x404402,
        
        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},
    	
	--p1
	[506] = {
		["maxVelocity"] = 216,
		["engineAcceleration"] = 17,
		["engineInertia"] = 50,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 420,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.05,
		["tractionLoss"] = 0.85,
		["tractionBias"] = 0.49,
		["suspensionForceLevel"] = 1.2,
		["centerOfMass"] = {0.0, -0.15, -0.3},
		["dragCoeff"] = 1.0,
		["suspensionHighSpeedDamping"] = 0.1,
		["suspensionLowerLimit"] = -0.10,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	-- Mercedes-Benz e420
	[550] = {
		["maxVelocity"] = 112,
		["engineAcceleration"] = 21,
		["engineInertia"] = 53,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 6,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.3,
		["tractionLoss"] = 0.67,
		["tractionBias"] = 0.48,
		["suspensionForceLevel"] = 0.45,
		["suspensionUpperLimit"] = 0.05,
		["suspensionLowerLimit"] = -0.15,
		["centerOfMass"] = {0.0, 0.2, -0.08},

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	-- audi rs4
	[580] = {
		["mass"] = 1200,
		["turnMass"] = 2000,
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.2,
		["tractionLoss"] = 0.75,
		["tractionBias"] = 0.49,
		["numberOfGears"] = 5,
		["maxVelocity"] = 170,
		["engineAcceleration"] = 25,
		["engineInertia"] = 40,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 30,
		["ABS"] = true,
		["steeringLock"] = 35,
		["suspensionHighSpeedDamping"] = 0.1,
		["suspensionUpperLimit"] = 0.25,
		["suspensionLowerLimit"] = -0.15,
		["suspensionFrontRearBias"] = 0.5,
		["suspensionAntiDiveMultiplier"] = 0,
		["seatOffsetDistance"] = 0.2,
		["collisionDamageMultiplier"] = 0.56,
		["modelFlags"] = 0x40040040,
		["handlingFlags"] = 0x404402,
        
        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,
                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,
                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,
                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,
                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	-- a8
	[405] = {
		["mass"] = 1200,
		["turnMass"] = 2000,
		["dragCoeff"] = 1.5,
		["centerOfMass"] = {0, 0, -0.05},
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1,
		["tractionLoss"] = 0.75,
		["tractionBias"] = 0.49,
		["numberOfGears"] = 5,
		["maxVelocity"] = 80,
		["engineAcceleration"] = 20,
		["engineInertia"] = 40,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = true,
		["steeringLock"] = 35,
		["suspensionForceLevel"] = 1.4,
		["suspensionDamping"] = 0.5,
		["suspensionHighSpeedDamping"] = 0.1,
		["suspensionUpperLimit"] = 0.25,
		["suspensionLowerLimit"] = -0.15,
		["suspensionFrontRearBias"] = 0.5,
		["suspensionAntiDiveMultiplier"] = 0,
		["seatOffsetDistance"] = 0.2,
		["collisionDamageMultiplier"] = 0.56,
		["modelFlags"] = 0x40040040,
		["handlingFlags"] = 0x404402,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,
                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	 -- Hemi Cuda
	 [475] = {
        ["maxVelocity"] = 160,
        ["engineAcceleration"] = 25.5,
        ["engineInertia"] = 48.0,
        ["engineType"] = "petrol",
       ["brakeDeceleration"] = 8.0,
        ["driveType"] = "rwd",
        ["steeringLock"] = 35.0,
       ["tractionMultiplier"] = 0.88,
       ["tractionLoss"] = 0.87,
       ["tractionBias"] = 0.49,
       ["suspensionForceLevel"] = 0.7,
       ["centerOfMass"] = { 0.0, -0.10, -0.15} ,
       ["suspensionDamping"] = 0.5,
       ["suspensionHighSpeedDamping"] = 2.0,
       ["mass"] = 1550,
       ["turnMass"] = 3500.0,

       ["tuningFlags"] = {
        ["engine"] = {
            [1] = {
                ["maxVelocity"] = 0,
                ["engineAcceleration"] = 0,  
            },

            [2] = {
                ["maxVelocity"] = 25,
                ["engineAcceleration"] = 2,  
            },

            [3] = {
                ["maxVelocity"] = 30,
                ["engineAcceleration"] = 3,  
            },

            [4] = {
                ["maxVelocity"] = 35,
                ["engineAcceleration"] = 4,  
            },
            
            [5] = {
                ["maxVelocity"] = 47.5,
                ["engineAcceleration"] = 3,  
            },

            ["maxLevel"] = 5
        },

        ["turbo"] = {
            [1] = {
                ["engineInertia"] = 0,
            },

            [2] = {
                ["engineInertia"] = 10,
            },

            [3] = {
                ["engineInertia"] = 15,
            },
            
            [4] = {
                ["engineInertia"] = 20,
            },

            [5] = {
                ["engineInertia"] = 3,                   
            },

            ["maxLevel"] = 5,
        },

        ["ecu"] = {
            [1] = {
                ["dragCoeff"] = 0,
                ["tractionLoss"] = 0,

            },

            [2] = {
                ["dragCoeff"] = -0.1,
                ["tractionLoss"] = 0.025,

            },
            
            [3] = {
                ["dragCoeff"] = -0.2,
                ["tractionLoss"] = 0.05,

            },

            [4] = {
                ["dragCoeff"] = -0.3,
                ["tractionLoss"] = 0.075,

            },

            [5] = {
                ["engineInertia"] = -20,  
            },

            ["maxLevel"] = 5,
        },

        ["gearbox"] = {
            [1] = {
                ["maxVelocity"] = 0, 
                ["engineAcceleration"] = 0,
            },

            [2] = {
                ["maxVelocity"] = 4, 
                ["engineAcceleration"] = 0.5,
            },

            [3] = {
                ["maxVelocity"] = 5, 
                ["engineAcceleration"] = 1,
            },

            [4] = {
                ["maxVelocity"] = 6, 
                ["engineAcceleration"] = 1.5,
            },

            [5] = {
                ["engineInertia"] = -30,  
            },

            ["maxLevel"] = 5,
        },

        ["suspension"] = {
            [1] = {
                ["tractionLoss"] = 0,
                ["tractionBias"] = 0,
            },

            [2] = {
                ["tractionLoss"] = 0.025,
                ["tractionBias"] = 0.02,	
            },
            
            [3] = {
                ["tractionLoss"] = 0.5,
                ["tractionBias"] = 0.05,
            },

            [4] = {
                ["tractionLoss"] = 0.75,
                ["tractionBias"] = 0.08,
            },

            [5] = {
                ["tractionLoss"] = 0.1,
                ["tractionBias"] = 0.11,
            },

            ["maxLevel"] = 5,
        },

        ["brakes"] = {
            [1] = {
                ["brakeDeceleration"] = 0,
            },

            [2] = {
                ["brakeDeceleration"] = 0.2,
            }, 
            
            [3] = {
                ["brakeDeceleration"] = 0.3,
            }, 
            
            [4] = {
                ["brakeDeceleration"] = 0.4,
            }, 
            
            [5] = {
                ["brakeDeceleration"] = 0.34,
                ["brakeBias"] = 0.38,
                ["tractionMultiplier"] = 0.23,
                ["tractionLoss"] = 0.11,
            }, 
            
            ["maxLevel"] = 5,
        },

        ["weight"] = {
            [1] = {
                ["mass"] = 0,
            },

            [2] = {
                ["mass"] = -5,
            },

            [3] = {
                ["mass"] = -10,
            },
            
            [4] = {
                ["mass"] = -15,
            },

            [5] = {
                ["mass"] = -20,
            },

            ["maxLevel"] = 5,
        },

        ["steeringLock"] = {
            [1] = {
                ["steeringLock"] = 0,
            }, 

            [2] = { -- 30
                ["steeringLock"] = 5,
            },
            
            [3] = { -- 40
                ["steeringLock"] = 15,
            },
            
            [4] = { -- 50
                ["steeringLock"] = 25,
            },

            [5] = { -- 60
                ["steeringLock"] = 35,
            },

            ["maxLevel"] = 5,
        },

        ["airrideLevel"] = {
            [1] = {
                ["suspensionLowerLimit"] = 0.20,
            },

            [2] = {
                ["suspensionLowerLimit"] = 0.15,
            },

            [3] = {
                ["suspensionLowerLimit"] = 0,
            },

            [4] = {
                ["suspensionLowerLimit"] = -0.1,
            },

            [5] = {
                ["suspensionLowerLimit"] = -0.15,
            },
        },
    }
    },

    	 -- Mercedes-Benz G65
	 [489] = {
        ["mass"] = 1900,
        ["turnMass"] = 3000,
        ["dragCoeff"] = 1,
        ["centerOfMass"] = {0.0, 0.1, -0.35},
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 0.8,
        ["tractionLoss"] = 0.71,
        ["tractionBias"] = 0.497,
        ["numberOfGears"] = 5,
        ["maxVelocity"] = 238,
        ["engineAcceleration"] = 29,
        ["engineInertia"] = 58,
        ["driveType"] = "awd",
        ["engineType"] = "diesel",
        ["brakeDeceleration"] = 350,
        ["brakeBias"] = 0.83,
        ["ABS"] = true,
        ["steeringLock"] = 30,
        ["suspensionForceLevel"] = 1,
        ["suspensionDamping"] = 30,
        ["suspensionHighSpeedDamping"] = 0.1,
        ["suspensionUpperLimit"] = 0.50,
        ["suspensionLowerLimit"] = -0.12,
        ["suspensionFrontRearBias"] = 0.4,
        ["suspensionAntiDiveMultiplier"] = 0.2,
        ["seatOffsetDistance"] = 0.2,
        ["collisionDamageMultiplier"] = 0.6,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
    },

	 --Dodge Demon SRT
	 [426] = {
		["mass"] = 1600,
		["turnMass"] = 3000,
		["dragCoeff"] = 1.8,
		["centerOfMass"] = { 0, -0.18, -0.3 } ,
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.0,
		["tractionLoss"] = 0.9,
		["tractionBias"] = 0.497,
		["numberOfGears"] = 5,
		["maxVelocity"] = 205,
		["engineAcceleration"] = 27,
		["engineInertia"] = 50,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = false,
		["steeringLock"] = 35,
		["monetary"] = 25000,
		["modelFlags"] = 0x40000001,
		["handlingFlags"] = 0x10308803,
		["headLight"] = 0,
		["tailLight"] = 1,
		["animGroup"] = 0,
		["suspensionUpperLimit"] = 0.28,
		["suspensionLowerLimit"] = -0.1,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

	-- coronett
	[603] = {
		["maxVelocity"] = 100,
		["engineAcceleration"] = 8,
		["engineInertia"] = 50,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 20,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionLoss"] = 0.79,
		["tractionBias"] = 0.5,
		["centerOfMass"] = {0.0, -0.15, 0.0},
		["suspensionDamping"] = 0.1,
		["suspensionForceLevel"] = 1,
		["suspensionUpperLimit"] = 0.05,
		["mass"] = 1500,
		["turnMass"] = 4000,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    	 -- Audi RS6 C7
	 [404] = {
		["mass"] = 1600,
		["turnMass"] = 3000,
		["dragCoeff"] = 1.8,
		["centerOfMass"] = { 0, 0.15, -0.3 } ,
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.2,
		["tractionLoss"] = 0.9,
		["tractionBias"] = 0.497,
		["numberOfGears"] = 5,
		["maxVelocity"] = 156,
		["engineAcceleration"] = 30,
		["engineInertia"] = 50,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = false,
		["steeringLock"] = 35,
		["monetary"] = 25000,
		["headLight"] = 0,
		["tailLight"] = 1,
		["animGroup"] = 0,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

	 -- Hummer H1
	 [470] = {
        ["maxVelocity"] = 172.5,
		["engineAcceleration"] = 25,
		["engineInertia"] = 53.0,
		["engineType"] = "petrol",
		["dragCoeff"] = 1.1,
		["brakeDeceleration"] = 500,
		["ABS"] = true,
		["steeringLock"] = 35.0,
		["driveType"] = "rwd",
		["tractionMultiplier"] = 0.93,
		["tractionLoss"] = 0.8,
		["tractionBias"] = 0.5,
		["suspensionDamping"] = 1,
		["suspensionUpperLimit"] = 0.15,
		["suspensionLowerLimit"] = -0.35,
		["suspensionForceLevel"] = 1.5,
		["suspensionHighSpeedDamping"] = 0,
		["suspensionAntiDiveMultiplier"] = 0.5,
		["turnMass"] = 5008.3,
		["mass"] = 2200,
		["centerOfMass"] = {0.0, 0.0, -0.3},
		["percentSubmerged"] = 100,
		["seatOffsetDistance"] = 0.26,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

	-- caprice
	[467] = {
		["maxVelocity"] = 80,
		["engineAcceleration"] = 5,
		["engineInertia"] = 47.0,
		["tractionMultiplier"] = 0.76,
		["tractionLoss"] = 0.86,
		["tractionBias"] = 0.6,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- sel300
	[516] = {
		["mass"] = 1600,
		["turnMass"] = 3000,
		["dragCoeff"] = 1.8,
		["centerOfMass"] = {0, 0.50, -0.3},
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.05,
		["tractionLoss"] = 0.9,
		["tractionBias"] = 0.497,
		["numberOfGears"] = 5,
		["maxVelocity"] = 110,
		["engineAcceleration"] = 7,
		["engineInertia"] = 50,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = false,
		["steeringLock"] = 35,
		["monetary"] = 25000,
		["modelFlags"] = 0x40000001,
		["handlingFlags"] = 0x10308803,
		["headLight"] = 0,
		["tailLight"] = 1,
		["animGroup"] = 0,
		["suspensionForceLevel"] = 1.5,
		["suspensionUpperLimit"] = 0.38,
		["suspensionLowerLimit"] = -0.17,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    -- Evo x
	[479] = {
        ["maxVelocity"] = 225,
        ["driveType"] = "rwd",
        ["brakeDeceleration"] = 500,
        ["steeringLock"] = 35.0,
        ["suspensionUpperLimit"] = 0.28,
        ["suspensionDamping"] = 80,
        ["numberOfGears"] = 5,
        ["suspensionForceLevel"] = 1 ,
        ["mass"] = 1750,
        ["turnMass"] = 3090,
        ["dragCoeff"] = 1.2,
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 1.02,
        ["tractionLoss"] = 0.6,
        ["tractionBias"] = 0.512,
        ["engineAcceleration"] = 36,
        ["engineInertia"] = 63,
        ["engineType"] = "diesel",
        ["ABS"] = true,
        ["monetary"] = 25000,
        ["headLight"] = 0,
        ["tailLight"] = 1,
        ["animGroup"] = 0,
        ["centerOfMass"] = { 0, 0.15, -0.3 },
		["suspensionAntiDiveMultiplier"] = 0.1,
		["seatOffsetDistance"] = 0.26,
		["collisionDamageMultiplier"] = 0.54,
		["suspensionHighSpeedDamping"] = 0.18,
		["suspensionUpperLimit"] = 0.17,
		["suspensionLowerLimit"] = -0.07,
		["suspensionAntiDiveMultiplier"] = 0,
    
        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
    },

        -- BMW 750i
	 [551] = {
		["maxVelocity"] = 158,
		["engineAcceleration"] = 42.0,
		["engineInertia"] = 53.0,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 18.5,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35.0,
		["tractionMultiplier"] = 1.3,
		["tractionLoss"] = 0.67,
		["tractionBias"] = 0.48,
		["suspensionForceLevel"] = 0.45,
		["suspensionUpperLimit"] = 0.05,
		["centerOfMass"] = { 0.0, 0.2, -0.08} ,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

	-- BMW x5
	[400] = {
		["maxVelocity"] = 172.5,
		["engineAcceleration"] = 25,
		["engineInertia"] = 53.0,
		["engineType"] = "petrol",
		["dragCoeff"] = 1.1,
		["brakeDeceleration"] = 500,
		["ABS"] = true,
		["steeringLock"] = 35.0,
		["driveType"] = "rwd",
		["tractionMultiplier"] = 0.93,
		["tractionLoss"] = 0.8,
		["tractionBias"] = 0.5,
		["suspensionDamping"] = 1,
		["suspensionUpperLimit"] = 0.15,
		["suspensionLowerLimit"] = -0.15,
		["suspensionForceLevel"] = 1.5,
		["suspensionHighSpeedDamping"] = 0,
		["suspensionAntiDiveMultiplier"] = 0.5,
		["turnMass"] = 5008.3,
		["mass"] = 2200,
		["centerOfMass"] = {0.0, 0.0, -0.3},
		["percentSubmerged"] = 100,
		["seatOffsetDistance"] = 0.26,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- Ferrari pista
	[411] = {
		["maxVelocity"] = 220,
		["engineAcceleration"] = 10,
		["engineInertia"] = 30,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 420,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35.0,
		["tractionMultiplier"] = 1.05,
		["tractionLoss"] = 0.85,
		["tractionBias"] = 0.49,
		["suspensionForceLevel"] = 1.2,
		["centerOfMass"] = {0.0, -0.15, -0.3},
		["dragCoeff"] = 1.0,
		["suspensionHighSpeedDamping"] = 0.1,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- Rover
	[579] = {
		["maxVelocity"] = 172,
		["engineAcceleration"] = 23,
		["engineInertia"] = 48,
		["engineType"] = "petrol",
		["dragCoeff"] = 2.0,
		["brakeDeceleration"] = 200.0,
		["ABS"] = true,
		["steeringLock"] = 35.0,
		["driveType"] = "rwd",
		["tractionMultiplier"] = 0.97,
		["tractionLoss"] = 0.8,
		["tractionBias"] = 0.5,
		["suspensionDamping"] = 0.75,
		["suspensionForceLevel"] = 3,
		["suspensionUpperLimit"] = 0.45,
		["suspensionLowerLimit"] = -0.1,
		["suspensionHighSpeedDamping"] = 0,
		["centerOfMass"] = { 0, 0, -0.2 },
		["collisionDamageMultiplier"] = 0.35,
		["seatOffsetDistance"] = 0.44,
		["headLight"] = 0,
		["suspensionAntiDiveMultiplier"] = 0.3,
		["turnMass"] = 6000,
		["brakeBias"] = 0.38,
		["monetary"] = 40000,
		["suspensionFrontRearBias"] = 0.45,
		["percentSubmerged"] = 80,
		["animGroup"] = 0,
		["mass"] = 2500,
		["modelFlags"] = 0x20,
		["handlingFlags"] = 0x4404,
		["tailLight"] = 1,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,
                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,
                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,
                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,
                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},
    
	-- chiron
	[503] = {
		["maxVelocity"] = 310,
		["engineAcceleration"] = 20,
		["engineInertia"] = 36,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 45,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.35,
		["tractionLoss"] = 0.80,
		["tractionBias"] = 0.49,
		["suspensionForceLevel"] = 1.2,
		["centerOfMass"] = {0.0, -0.0, -0.3},
		["dragCoeff"] = 1,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }

    },

	-- Wiesmann
	[502] = {
		["maxVelocity"] = 153,
		["engineAcceleration"] = 11,
		["engineInertia"] = 25,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 390,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.38,
		["tractionLoss"] = 0.69,
		["tractionBias"] = 0.49,
		["suspensionForceLevel"] = 1.35,
		["centerOfMass"] = {0.0, 0.1, -0.3},
		["dragCoeff"] = 1,
		["suspensionUpperLimit"] = 0.25,
		["suspensionHighSpeedDamping"] = 0.1,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- Mercedes sls
	[494] = {
		["maxVelocity"] = 200,
		["engineAcceleration"] = 25,
		["engineInertia"] = 50,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 420.0,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35.0,
		["tractionMultiplier"] = 1.05,
		["tractionLoss"] = 0.85,
		["tractionBias"] = 0.49,
		["suspensionForceLevel"] = 1.2,
		["centerOfMass"] = { 0.0, -0.15, -0.3},
		["dragCoeff"] = 1.0,
		["suspensionHighSpeedDamping"] = 0.1,
		["suspensionLowerLimit"] = -0.10,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},
    
	-- bmw f10
	[492] = {
		["dragCoeff"] = 1.5,
		["mass"] = 2250,
		["turnMass"] = 2400,
		["centerOfMass"] = {0, -0.15, -0.35},
		["tractionMultiplier"] = 1.1,
		["tractionLoss"] = 0.75,
		["tractionBias"] = 0.30,
		["numberOfGears"] = 5,
		["maxVelocity"] = 209,
		["engineAcceleration"] = 15,
		["engineInertia"] = 40,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 18.5,
		["brakeBias"] = 0.5,
		["ABS"] = true,
		["steeringLock"] = 40,
		["suspensionForceLevel"] = 1.8,
		["suspensionDamping"] = 0.5,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	 -- Mercedes-Benz C63 AMG
	 [466] = {
        ["mass"] = 1950,
        ["turnMass"] = 4351,
        ["dragCoeff"] = 1.2,
        ["centerOfMass"] = {0.0, 0.1, -0.15},
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 0.70,
        ["tractionLoss"] = 0.71,
        ["tractionBias"] = 0.497,
        ["numberOfGears"] = 5,
        ["maxVelocity"] = 200,
        ["engineAcceleration"] = 29,
        ["engineInertia"] = 57,
        ["driveType"] = "awd",
        ["engineType"] = "diesel",
        ["brakeDeceleration"] = 350,
        ["brakeBias"] = 0.83,
        ["ABS"] = true,
        ["steeringLock"] = 30,
        ["suspensionForceLevel"] = 0.9,
        ["suspensionDamping"] = 60,
        ["suspensionHighSpeedDamping"] = 0.1,
        ["suspensionUpperLimit"] = 0.19,
        ["suspensionLowerLimit"] = -0.18,
        ["suspensionFrontRearBias"] = 0.4,
        ["suspensionAntiDiveMultiplier"] = 0.2,
        ["seatOffsetDistance"] = 0.2,
        ["collisionDamageMultiplier"] = 0.6,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
    },

	-- r8 spyder
	[533] = {
		["maxVelocity"] = 211,
		["engineAcceleration"] = 34,
		["engineInertia"] = 54,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 390,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.151,
		["tractionLoss"] = 0.93,
		["tractionBias"] = 0.36,
		["centerOfMass"] = {0.0, -0.3, -0.3},
		["suspensionDamping"] = 0.2,
		["suspensionForceLevel"] = 1.05,
		["mass"] = 1550,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

    -- nissan gt-r
	[587] = {
		["mass"] = 1400,
		["turnMass"] = 2600,
		["dragCoeff"] = 1,
		["centerOfMass"] = {0, 0.1, -0.1},
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.05,
		["tractionLoss"] = 0.85,
		["tractionBias"] = 0.533,
		["numberOfGears"] = 5,
		["maxVelocity"] = 185,
		["engineAcceleration"] = 27,
		["engineInertia"] = 40,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = true,
		["steeringLock"] = 35,
		["suspensionForceLevel"] = 1.2,
		["suspensionDamping"] = 0.2,
		["suspensionHighSpeedDamping"] = 0,
		["suspensionUpperLimit"] = 0.3,
		["suspensionLowerLimit"] = -0.1,
		["suspensionFrontRearBias"] = 0.5,
		["suspensionAntiDiveMultiplier"] = 0.3,
		["seatOffsetDistance"] = 0.25,
		["collisionDamageMultiplier"] = 0.6,
		["monetary"] = 35000,
		["modelFlags"] = 0x40002804,
		["handlingFlags"] = 0x300002,
		["headLight"] = 1,
		["tailLight"] = 1,
		["animGroup"] = 0,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- audi 80
	[585] = {
		["maxVelocity"] = 155,
		["engineAcceleration"] = 26.5,
		["engineInertia"] = 50,
		["turnMass"] = 3500,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.1,
		["tractionLoss"] = 0.8,
		["tractionBias"] = 0.5,
		["suspensionDamping"] = 0.9,
		["centerOfMass"] = {0.0, 0.0, -0.6},
		["turnMass"] = 3000,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- e500
	[507] = {
		["maxVelocity"] = 155,
		["engineAcceleration"] = 26.5,
		["engineInertia"] = 50,
		["turnMass"] = 3500,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35,
		["tractionMultiplier"] = 1.1,
		["tractionLoss"] = 0.8,
		["tractionBias"] = 0.5,
		["suspensionDamping"] = 0.9,
		["centerOfMass"] = {0.0, 0.0, -0.6},
		["turnMass"] = 3000,

	

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},
    
	 -- Audi RS6 Police
	 [598] = {
		["mass"] = 1700,
		["turnMass"] = 1500,
		["dragCoeff"] = 1.3,
		["centerOfMass"] = {0, 0.2, 0},
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.2,
		["tractionLoss"] = 1,
		["tractionBias"] = 0.445,
		["numberOfGears"] = 5,
		["maxVelocity"] = 285,
		["engineAcceleration"] = 37,
		["engineInertia"] = -30,
		["driveType"] = "awd",
		["engineType"] = "diesel",
		["brakeDeceleration"] = 34.4,
		["ABS"] = true,
		["steeringLock"] = 40,
		["suspensionForceLevel"] = 1,
		["suspensionDamping"] = 100,
		["suspensionHighSpeedDamping"] = 0.1,
		["suspensionUpperLimit"] = 0.23,
		["suspensionLowerLimit"] = -0.16,
		["suspensionFrontRearBias"] = 0.5,
		["suspensionAntiDiveMultiplier"] = 0.2,
		["seatOffsetDistance"] = 0.2,
		["collisionDamageMultiplier"] = 0.24,
		["modelFlags"] = 0x1000002,
		["handlingFlags"] = 0x1340002,
		["headLight"] = 0,
		["brakeBias"] = 0.23,
		["monetary"] = 25000,
		["animGroup"] = 0,
		["tailLight"] = 1,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
                    ["engineAcceleration"] = 0,  
                    ["engineInertia"] = 0,
                },
    
                [2] = {
                    ["maxVelocity"] = 25,
                    ["engineAcceleration"] = 2,  
                    ["engineInertia"] = 10,
                },
    
                [3] = {
                    ["maxVelocity"] = 30,
                    ["engineAcceleration"] = 3,  
                    ["engineInertia"] = 15,
                },
    
                [4] = {
                    ["maxVelocity"] = 35,
                    ["engineAcceleration"] = 4,  
                    ["engineInertia"] = 20,
                },
                
                [5] = {
                    ["maxVelocity"] = 40,
                    ["engineAcceleration"] = 5,  
                    ["engineInertia"] = 25,
                },
    
                ["maxLevel"] = 5
            },		
            
            ["turbo"] = {
                [1] = {
                    ["maxVelocity"] = 0,
                    ["engineAcceleration"] = 0,  
                    ["engineInertia"] = 0,
                },
    
                [2] = {
                    ["maxVelocity"] = 4,
                    ["engineAcceleration"] = 3,
                    ["engineInertia"] = 10,
                },
    
                [3] = {
                    ["maxVelocity"] = 5,
                    ["engineAcceleration"] = 4,
                    ["engineInertia"] = 15,
                },
                
                [4] = {
                    ["maxVelocity"] = 6,
                    ["engineAcceleration"] = 5,
                    ["engineInertia"] = 20,
                },
    
                [5] = {
                    ["maxVelocity"] = 7,
                    ["engineAcceleration"] = 6,
                    ["engineInertia"] = 25,                   
                },
    
                ["maxLevel"] = 5,
            },
            
            ["ecu"] = {
                [1] = {
                    ["tractionLoss"] = 0,
                },
    
                [2] = {
                    ["tractionLoss"] = 0.025,
                },
                
                [3] = {
                    ["tractionLoss"] = 0.05,
                },
    
                [4] = {
                    ["tractionLoss"] = 0.075,
                },
    
                [5] = {
                    ["tractionLoss"] = 0.1,
                },
    
                ["maxLevel"] = 5,
            },
            
            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },
    
                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },
    
                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },
    
                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },
    
                [5] = {
                    ["maxVelocity"] = 7, 
                    ["engineAcceleration"] = 2,
                },
    
                    ["maxLevel"] = 5,
                },
            
            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
                    ["tractionBias"] = 0,
                },
    
                [2] = {
                    ["tractionLoss"] = 0.025,
                    ["tractionBias"] = 0.02,	
                },
                
                [3] = {
                    ["tractionLoss"] = 0.5,
                    ["tractionBias"] = 0.05,
                },
    
                [4] = {
                    ["tractionLoss"] = 0.75,
                    ["tractionBias"] = 0.08,
                },
    
                [5] = {
                    ["tractionLoss"] = 0.1,
                    ["tractionBias"] = 0.11,
                },
    
                ["maxLevel"] = 5,
            },
            
            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },
    
                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
                
                [3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
                
                [4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
                
                [5] = {
                    ["brakeDeceleration"] = 0.6,
                }, 
                
                ["maxLevel"] = 5,
            },
            
            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },
    
                [2] = {
                    ["mass"] = -5,
                },
    
                [3] = {
                    ["mass"] = -10,
                },
                
                [4] = {
                    ["mass"] = -15,
                },
    
                [5] = {
                    ["mass"] = -20,
                },
    
                ["maxLevel"] = 5,
            },
            
            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 
    
                [2] = { -- 30
                    ["steeringLock"] = -10,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 0,
                },
                
                [4] = { -- 50
                    ["steeringLock"] = 10,
                },
    
                [5] = { -- 60
                    ["steeringLock"] = 20,
                },
    
                ["maxLevel"] = 5,
            },
    
            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },
    
                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },
    
                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },
    
                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },
    
                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

	 -- BMW M5 Police
	 [596] = {
		["mass"] = 1600,
		["turnMass"] = 3000,
		["dragCoeff"] = 1.8,
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 0.9,
		["tractionLoss"] = 0.9,
		["tractionBias"] = 0.497,
		["numberOfGears"] = 5,
		["maxVelocity"] = 236,
		["engineAcceleration"] = 34,
		["engineInertia"] = 50,
		["driveType"] = "awd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 90,
		["ABS"] = true,
		["steeringLock"] = 35,
		["suspensionForceLevel"] = 0.8,
		["suspensionDamping"] = 0.5,
		["suspensionHighSpeedDamping"] = 0.1,
		["suspensionUpperLimit"] = 0.3,
		["suspensionFrontRearBias"] = 0.55,
		["suspensionAntiDiveMultiplier"] = 0.5,
		["suspensionLowerLimit"] = -0.1,
		["seatOffsetDistance"] = 0.2,
		["collisionDamageMultiplier"] = 0.60,
		["monetary"] = 25000,
		["handlingFlags"] = 0x10308803,
		["headLight"] = 0,
		["tailLight"] = 1,
		["animGroup"] = 0,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

	 -- Opel Astra H
	 [597] = {
		["mass"] = 1300,
		["turnMass"] = 3000,
		["dragCoeff"] = 1.8,
		["centerOfMass"] = {0, 0.15, -0.3},
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 1.28,
		["tractionLoss"] = 1.0,
		["tractionBias"] = 0.497,
		["numberOfGears"] = 5,
		["maxVelocity"] = 310,
		["engineAcceleration"] = 30,
		["engineInertia"] = 40,
		["driveType"] = "awd", 
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = false,
		["steeringLock"] = 35,
		["monetary"] = 25000,
		["modelFlags"] = 0x40000001,
		["handlingFlags"] = 0x10308803,
		["headLight"] = 0,
		["tailLight"] = 1,
		["animGroup"] = 0,
		["suspensionUpperLimit"] = 0.20,
		["suspensionLowerLimit"] = -0.08,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

	-- Porsche 918 Spyder
	[480] = {
		["mass"] = 1600,
		["turnMass"] = 3000,
		["dragCoeff"] = 1.8,
		["percentSubmerged"] = 75,
		["tractionMultiplier"] = 0.9,
		["tractionLoss"] = 0.9,
		["tractionBias"] = 0.497,
		["numberOfGears"] = 5,
		["maxVelocity"] = 180,
		["engineAcceleration"] = 32,
		["engineInertia"] = 45,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 50,
		["ABS"] = false,
		["steeringLock"] = 35,
		["headLight"] = 0,
		["tailLight"] = 1,
		["animGroup"] = 0,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	 -- Honda CRX
	 [542] = {
		["maxVelocity"] = 126,
		["engineAcceleration"] = 19.0,
		["engineInertia"] = 50.0,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 500.0,
		["steeringLock"] = 35.0,
		["driveType"] = "rwd",
		["numberOfGears"] = 3,
		["tractionMultiplier"] = 0.65,
		["tractionLoss"] = 0.8,
		["tractionBias"] = 0.52,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	 },

	-- Bugatty veyron
	[415] = {
		["maxVelocity"] = 260,
		["engineAcceleration"] = 35,
		["engineInertia"] = 59.0,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 390.0,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 35.0,
		["tractionMultiplier"] = 1.51,
		["tractionLoss"] = 0.93,
		["tractionBias"] = 0.36,
		["centerOfMass"] = { 0.0, 0.25, -0.6},
		["suspensionDamping"] = 0.2,
		["suspensionForceLevel"] = 0.75,
		["mass"] = 1550,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- Ford mustang
	[527] = {
		["maxVelocity"] = 180,
		["engineAcceleration"] = 25,
		["engineInertia"] = 50.0,
		["tractionMultiplier"] = 0.75,
		["tractionLoss"] = 0.84,
		["tractionBias"] = 0.55,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- Mercedes e250
	[438] = {
        ["mass"] = 1950,
        ["turnMass"] = 4350,
        ["dragCoeff"] = 2.3,
        ["centerOfMass"] = {0.0, 0.1, -0.15},
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 0.60,
        ["tractionLoss"] = 0.74,
        ["tractionBias"] = 0.51,
        ["numberOfGears"] = 5,
        ["maxVelocity"] = 200,
        ["engineAcceleration"] = 30,
        ["engineInertia"] = 55,
        ["driveType"] = "awd",
        ["engineType"] = "diesel",
        ["brakeDeceleration"] = 35,
        ["brakeBias"] = 0.47,
        ["ABS"] = true,
        ["steeringLock"] = 30,
        ["suspensionForceLevel"] = 1.1,
        ["suspensionDamping"] = 30,
        ["suspensionHighSpeedDamping"] = 1.5,
        ["suspensionUpperLimit"] = 0.15,
        ["suspensionLowerLimit"] = -0.13,
        ["suspensionFrontRearBias"] = 0.53,
        ["suspensionAntiDiveMultiplier"] = 0.3,
        ["seatOffsetDistance"] = 0.2,
        ["collisionDamageMultiplier"] = 0.4,
        ["modelFlags"] = 0x2000,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
   },

	-- Pontiac Firebird
	[402] = {
		["maxVelocity"] = 98,
		["engineAcceleration"] = 16,
		["engineInertia"] = 47.0,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 100.0,
		["driveType"] = "rwd",
		["steeringLock"] = 35.0,
		["tractionMultiplier"] = 1.03,
		["tractionLoss"] = 0.75,
		["tractionBias"] = 0.49,
		["suspensionForceLevel"] = 1,
		["centerOfMass"] = {0.0, 0.1, -0.15},
		["suspensionDamping"] = 0.3,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- ford Focus SVT
	[401] = {
		["mass"] = 1400,
		["turnMass"] = 3000,
		["dragCoeff"] = 1.1,
		["centerOfMass"] = {0, -0.15, -0.3},
		["percentSubmerged"] = 70,
		["tractionMultiplier"] = 1,
		["tractionLoss"] = 0.83,
		["tractionBias"] = 0.48,
		["numberOfGears"] = 5,
		["maxVelocity"] = 106,
		["engineAcceleration"] = 20,
		["engineInertia"] = 145,
		["driveType"] = "rwd",
		["engineType"] = "petrol",
		["brakeDeceleration"] = 20,
		["ABS"] = true,
		["steeringLock"] = 35,
		["suspensionForceLevel"] = 1,
		["suspensionDamping"] = 0.3,
		["suspensionHighSpeedDamping"] = 0.1,
		["suspensionUpperLimit"] = 0.31,
		["suspensionLowerLimit"] = -0.15,
		["suspensionFrontRearBias"] = 0.57,
		["suspensionAntiDiveMultiplier"] = 0,
		["collisionDamageMultiplier"] = 0.5,
		["modelFlags"] = 0x40000040,
		["handlingFlags"] = 0x104402,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- Lexus LFA
	[429] = {
		["maxVelocity"] = 131,
		["engineAcceleration"] = 31.3,
		["engineInertia"] = 40,
		["tractionMultiplier"] = 0.83,
		["tractionLoss"] = 0.85,
		["tractionBias"] = 0.47,
		["brakeDeceleration"] = 50,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},

	-- audi Quattro
	[602] = {
		["maxVelocity"] = 170,
		["engineAcceleration"] = 21,
		["engineInertia"] = 38,
		["engineType"] = "petrol",
		["brakeDeceleration"] = 120,
		["ABS"] = true,
		["driveType"] = "rwd",
		["steeringLock"] = 36,
		["tractionMultiplier"] = 1.25,
		["tractionLoss"] = 0.75,
		["tractionBias"] = 0.43,
		["suspensionForceLevel"] = 1.1,
		["centerOfMass"] = {0.0, -0.0, -0.3},
		["dragCoeff"] = 1,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},
	

	-- Camaro ZL 1
	[541] = {
        ["maxVelocity"] = 252.5,
        ["driveType"] = "rwd",
        ["brakeDeceleration"] = 30,
        ["steeringLock"] = 35.0,
        ["suspensionUpperLimit"] = 0.25,
        ["suspensionDamping"] = 1,
        ["numberOfGears"] = 5,
        ["suspensionForceLevel"] = 1.3,
        ["mass"] = 1320,
        ["turnMass"] = 2500,
        ["dragCoeff"] = 1.3,
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 1,
        ["tractionLoss"] = 0.79,
        ["tractionBias"] = 0.45,
        ["engineAcceleration"] = 34,
        ["engineInertia"] = 57,
        ["engineType"] = "diesel",
        ["ABS"] = true,
        ["monetary"] = 25000,
        ["headLight"] = 0,
        ["tailLight"] = 1,
        ["animGroup"] = 0,
        ["centerOfMass"] = { 0, -0.15, -0.3 },
        ["brakeBias"] = 0.69,
        ["suspensionFrontRearBias"] = 0.45,
        ["seatOffsetDistance"] = 0.15,
        ["collisionDamageMultiplier"] = 0.54,
        ["suspensionAntiDiveMultiplier"] = 0.2,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },


                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.23,
                    ["tractionLoss"] = 0.11,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
	},
	

	[445] = {
        ["mass"] = 2200,
        ["turnMass"] = 3300,
        ["dragCoeff"] = 1.3,
        ["centerOfMass"] = {0.0, 0.1, -0.13},
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 1.15,
        ["tractionLoss"] = 1.09,
        ["tractionBias"] = 0.45,
        ["numberOfGears"] = 5,
        ["maxVelocity"] = 220,
        ["engineAcceleration"] = 30.3,
        ["engineInertia"] = 30,
        ["driveType"] = "fwd",
        ["engineType"] = "diesel",
        ["brakeDeceleration"] = 66,
        ["brakeBias"] = 1.08,
        ["ABS"] = true,
        ["steeringLock"] = 30,
        ["suspensionForceLevel"] = 1.35,
        ["suspensionDamping"] = 30,
        ["suspensionHighSpeedDamping"] = 0.6,
        ["suspensionUpperLimit"] = 0.24,
        ["suspensionLowerLimit"] = -0.16,
        ["suspensionFrontRearBias"] = 0.5,
        ["suspensionAntiDiveMultiplier"] = 0.8,
        ["seatOffsetDistance"] = 0.154,
        ["collisionDamageMultiplier"] = 0.52,
        ["modelFlags"] = 0x2000,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,
                },
				
				[4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,
                },

                [5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,                
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["dragCoeff"] = -0.4,
                    ["tractionLoss"] = 0.1,
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 2,
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.22,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.26,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.30,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
   },

    [540] = {
        ["maxVelocity"] = 220,
        ["driveType"] = "rwd",
        ["brakeDeceleration"] = 30,
        ["steeringLock"] = 35.0,
        ["suspensionUpperLimit"] = 0.28,
        ["suspensionDamping"] = 80,
        ["numberOfGears"] = 5,
        ["suspensionForceLevel"] = 0.8,
        ["mass"] = 2000,
        ["turnMass"] = 2200,
        ["dragCoeff"] = 1.2,
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 1.4,
        ["tractionLoss"] = 0.9,
        ["tractionBias"] = 0.34,
        ["engineAcceleration"] = 13,
        ["engineInertia"] = 40,
        ["engineType"] = "diesel",
        ["monetary"] = 19000,
        ["headLight"] = 0,
        ["tailLight"] = 3,
        ["animGroup"] = 0,
        ["centerOfMass"] = { 0, 0.15, -0.3 },
		["suspensionAntiDiveMultiplier"] = 0.1,
		["seatOffsetDistance"] = 0.25,
		["collisionDamageMultiplier"] = 0.54,
		["suspensionLowerLimit"] = -0.16,
		["brakeBias"] = 0.05,
		["suspensionFrontRearBias"] = 0.56,
		["modelFlags"] = 0x0,

        
        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 33.3,
					["engineAcceleration"] = 4,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
                    ["maxVelocity"] = 33.3,
					["engineInertia"] = -38, 
                    ["engineAcceleration"] = 4,                  
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["tractionLoss"] = 0,

                },

                [2] = {
					["tractionLoss"] = 0.01,

                },
				
				[3] = {
					["tractionLoss"] = 0.07,

                },

                [4] = {
                    ["tractionLoss"] = 0.07,

                },

                [5] = {
                    ["tractionLoss"] = 0.1,

                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["maxVelocity"] = 33.3,
                    ["engineAcceleration"] = 4,
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                    ["brakeBias"] = 0,
                    ["tractionMultiplier"] = 0,
                    ["tractionLoss"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = -0.1,
                    ["brakeBias"] = 0.07,
                    ["tractionMultiplier"] = -0.1,
                    ["tractionLoss"] = 0.01,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = -3.4,
                    ["brakeBias"] = 0.09,
                    ["tractionMultiplier"] = -0.2,
                    ["tractionLoss"] = 0.07,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = -6.7,
                    ["brakeBias"] = 0.12,
                    ["tractionMultiplier"] = -0.3,
                    ["tractionLoss"] = 0.07,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = -10,
                    ["brakeBias"] = 0.15,
                    ["tractionMultiplier"] = -0.4 ,
                    ["tractionLoss"] = 0.1,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
    },

    [562] = {
		["mass"] = 1700, 
		["turnMass"] = 3000, 
		["dragCoeff"] = 2,
		["percentSubmerged"] = 30,
		["tractionMultiplier"] = 1,
		["tractionLoss"] = 0.9,  
		["tractionBias"] = 0.455, 
		["numberOfGears"] = 5,
		["engineType"] = "petrol",
		["maxVelocity"] = 150,  
		["engineAcceleration"] = 10,  
		["engineInertia"] = 35,
		["driveType"] = "rwd", 
		["brakeDeceleration"] = 10, 
		["ABS"] = false,
		["steeringLock"] = 25, 
		["suspensionUpperLimit"] = 0.3,
		["suspensionLowerLimit"] = -0.10,
		["suspensionForceLevel"] = 1,
		["suspensionHighSpeedDamping"] = 0,
		["suspensionDamping"] = 0.2,
		["suspensionAntiDiveMultiplier"] = 0.3,
		["suspensionFrontRearBias"] = 0.5,
        ["modelFlags"] = 0x40000804,
        
        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
					["engineInertia"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
					["engineInertia"] = 10,
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
					["engineInertia"] = 15,
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
					["engineInertia"] = 20,
                },
				
				[5] = {
                    ["maxVelocity"] = 40,
					["engineAcceleration"] = 5,  
					["engineInertia"] = 25,
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
					["engineInertia"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4,
					["engineAcceleration"] = 3,
                    ["engineInertia"] = 10,
                },

                [3] = {
                    ["maxVelocity"] = 5,
                    ["engineAcceleration"] = 4,
					["engineInertia"] = 15,
                },
				
				[4] = {
                    ["maxVelocity"] = 6,
                    ["engineAcceleration"] = 5,
					["engineInertia"] = 20,
                },

                [5] = {
                    ["maxVelocity"] = 7,
                    ["engineAcceleration"] = 6,
					["engineInertia"] = 25,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["dragCoeff"] = -0.4,
                    ["tractionLoss"] = 0.1,

                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["maxVelocity"] = 7, 
                    ["engineAcceleration"] = 2,
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.2,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.3,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.4,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.6,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
    },
	
	[419] = {
        ["mass"] = 2200,
        ["turnMass"] = 3300,
        ["dragCoeff"] = 1.3,
        ["centerOfMass"] = {0.0, 0.1, -0.13},
        ["percentSubmerged"] = 75,
        ["tractionMultiplier"] = 0.85,
        ["tractionLoss"] = 0.74,
        ["tractionBias"] = 0.45,
        ["numberOfGears"] = 5,
        ["maxVelocity"] = 250,
        ["engineAcceleration"] = 22.3,
        ["engineInertia"] = 56,
        ["driveType"] = "fwd",
        ["engineType"] = "diesel",
        ["brakeDeceleration"] = 66,
        ["brakeBias"] = 0.7,
        ["ABS"] = true,
        ["steeringLock"] = 30,
        ["suspensionForceLevel"] = 0.7,
        ["suspensionDamping"] = 30,
        ["suspensionHighSpeedDamping"] = 0.6,
        ["suspensionUpperLimit"] = 0.15,
        ["suspensionLowerLimit"] = -0.1,
        ["suspensionFrontRearBias"] = 0.5,
        ["suspensionAntiDiveMultiplier"] = 0.8,
        ["seatOffsetDistance"] = 0.154,
        ["collisionDamageMultiplier"] = 0.52,
        ["modelFlags"] = 0x2000,

        ["tuningFlags"] = {
            ["engine"] = {
                [1] = {
                    ["maxVelocity"] = 0,
					["engineAcceleration"] = 0,  
                },

                [2] = {
                    ["maxVelocity"] = 25,
					["engineAcceleration"] = 2,  
                },

                [3] = {
                    ["maxVelocity"] = 30,
					["engineAcceleration"] = 3,  
                },

                [4] = {
                    ["maxVelocity"] = 35,
					["engineAcceleration"] = 4,  
                },
				
				[5] = {
                    ["maxVelocity"] = 47.5,
					["engineAcceleration"] = 3,  
                },

                ["maxLevel"] = 5
            },

            ["turbo"] = {
                [1] = {
					["engineInertia"] = 0,
                },

                [2] = {
                    ["engineInertia"] = 10,
                },

                [3] = {
					["engineInertia"] = 15,
                },
				
				[4] = {
					["engineInertia"] = 20,
                },

                [5] = {
					["engineInertia"] = 3,                   
                },

                ["maxLevel"] = 5,
            },

            ["ecu"] = {
                [1] = {
					["dragCoeff"] = 0,
					["tractionLoss"] = 0,

                },

                [2] = {
					["dragCoeff"] = -0.1,
					["tractionLoss"] = 0.025,

                },
				
				[3] = {
					["dragCoeff"] = -0.2,
					["tractionLoss"] = 0.05,

                },

                [4] = {
                    ["dragCoeff"] = -0.3,
                    ["tractionLoss"] = 0.075,

                },

                [5] = {
                    ["engineInertia"] = -20,  
                },

                ["maxLevel"] = 5,
            },

            ["gearbox"] = {
                [1] = {
                    ["maxVelocity"] = 0, 
                    ["engineAcceleration"] = 0,
                },

                [2] = {
                    ["maxVelocity"] = 4, 
                    ["engineAcceleration"] = 0.5,
                },

                [3] = {
                    ["maxVelocity"] = 5, 
                    ["engineAcceleration"] = 1,
                },

                [4] = {
                    ["maxVelocity"] = 6, 
                    ["engineAcceleration"] = 1.5,
                },

                [5] = {
                    ["engineInertia"] = -30,  
                },

                ["maxLevel"] = 5,
            },

            ["suspension"] = {
                [1] = {
                    ["tractionLoss"] = 0,
					["tractionBias"] = 0,
                },

                [2] = {
                    ["tractionLoss"] = 0.025,
					["tractionBias"] = 0.02,	
                },
				
				[3] = {
                    ["tractionLoss"] = 0.5,
					["tractionBias"] = 0.05,
                },

                [4] = {
                    ["tractionLoss"] = 0.75,
					["tractionBias"] = 0.08,
                },

                [5] = {
                    ["tractionLoss"] = 0.1,
					["tractionBias"] = 0.11,
                },

                ["maxLevel"] = 5,
            },

            ["brakes"] = {
                [1] = {
                    ["brakeDeceleration"] = 0,
                    ["brakeBias"] = 0,
                    ["tractionMultiplier"] = 0,
                    ["tractionLoss"] = 0,
                },

                [2] = {
                    ["brakeDeceleration"] = 0.22,
                    ["brakeBias"] = 0.26,
                    ["tractionMultiplier"] = 0.15,
                    ["tractionLoss"] = 0.20,
                }, 
				
				[3] = {
                    ["brakeDeceleration"] = 0.26,
                    ["brakeBias"] = 0.30,
                    ["tractionMultiplier"] = 0.20,
                    ["tractionLoss"] = 0.25,
                }, 
				
				[4] = {
                    ["brakeDeceleration"] = 0.30,
                    ["brakeBias"] = 0.34,
                    ["tractionMultiplier"] = 0.25,
                    ["tractionLoss"] = 0.30,
                }, 
				
				[5] = {
                    ["brakeDeceleration"] = 0.34,
                    ["brakeBias"] = 0.38,
                    ["tractionMultiplier"] = 0.30,
                    ["tractionLoss"] = 0.35,
                }, 
				
                ["maxLevel"] = 5,
            },

            ["weight"] = {
                [1] = {
                    ["mass"] = 0,
                },

                [2] = {
                    ["mass"] = -5,
                },

                [3] = {
                    ["mass"] = -10,
                },
				
				[4] = {
                    ["mass"] = -15,
                },

                [5] = {
                    ["mass"] = -20,
                },

                ["maxLevel"] = 5,
            },

            ["steeringLock"] = {
                [1] = {
                    ["steeringLock"] = 0,
                }, 

                [2] = { -- 30
                    ["steeringLock"] = 5,
                },
                
                [3] = { -- 40
                    ["steeringLock"] = 15,
                },
				
				[4] = { -- 50
                    ["steeringLock"] = 25,
                },

				[5] = { -- 60
                    ["steeringLock"] = 35,
                },

                ["maxLevel"] = 5,
            },

            ["airrideLevel"] = {
                [1] = {
                    ["suspensionLowerLimit"] = 0.20,
                },

                [2] = {
                    ["suspensionLowerLimit"] = 0.15,
                },

                [3] = {
                    ["suspensionLowerLimit"] = 0,
                },

                [4] = {
                    ["suspensionLowerLimit"] = -0.1,
                },

                [5] = {
                    ["suspensionLowerLimit"] = -0.15,
                },
            },
        }
   },

}