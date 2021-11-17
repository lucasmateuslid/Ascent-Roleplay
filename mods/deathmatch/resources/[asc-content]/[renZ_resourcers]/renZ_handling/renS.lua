-- Ensinamento by: NaZe Edit's

function loadHandling(v)


if getElementModel(v) == 596 then 		-- frontier
			setVehicleHandling(v, "mass", 4200)
			setVehicleHandling(v, "turnMass", 11500)
			setVehicleHandling(v, "dragCoeff", 1.8)
			setVehicleHandling(v, "centerOfMass", { 0, 0.01, -0.5 } )
			setVehicleHandling(v, "percentSubmerged", 80)
			setVehicleHandling(v, "tractionMultiplier", 1.03)
			setVehicleHandling(v, "tractionLoss", 0.805)
			setVehicleHandling(v, "tractionBias", 0.506)
			setVehicleHandling(v, "numberOfGears", 5)
			setVehicleHandling(v, "maxVelocity", 250) -------------------/ VELOCIDADE MÀXIMA
			setVehicleHandling(v, "engineAcceleration", 65) -------------------/ FORÇA DE ACELERAÇÃO
			setVehicleHandling(v, "engineInertia", 100)
			setVehicleHandling(v, "driveType", "fwd") -------------------/ TIPO DE TRAÇÃO
			setVehicleHandling(v, "engineType", "petrol")
			setVehicleHandling(v, "brakeDeceleration", 2)
			setVehicleHandling(v, "ABS", true)
			setVehicleHandling(v, "steeringLock", 26)
			setVehicleHandling(v, "headLight", 0)
			setVehicleHandling(v, "tailLight", 1)
			setVehicleHandling(v, "animGroup", 0)
			setVehicleHandling(v, "suspensionUpperLimit", 0)
			setVehicleHandling(v, "suspensionLowerLimit", 9)
			setVehicleHandling(v, "collisionDamageMultiplier", 0.0)
		end