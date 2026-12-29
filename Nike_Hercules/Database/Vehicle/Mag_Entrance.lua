-- MIM-14 Nike-Hercules underground magazine entrance. Supplies launchers.
-- Set up like the 5-ton truck, because in DCS only truck-type ground units carry the supply setting; it just cannot really drive.

GT = {};
set_recursive_metatable(GT, GT_t.generic_wheel_vehicle)
set_recursive_metatable(GT.chassis, GT_t.CH_t.M818);

GT.visual.shape = "Nike_Magazine_Entrance"
GT.visual.shape_dstr = "Nike_Magazine_Entrance_destroyed"

GT.CustomAimPoint = {0, 0.7, 0}

--chassis
GT.swing_on_run = false
GT.chassis.life = 4;
GT.chassis.mass = 9000;
GT.chassis.length = 7.2;
GT.chassis.width = 4.4;
GT.chassis.max_road_velocity = 0.01; -- m/s, a building does not drive
GT.chassis.r_max = 0.55; -- wheel radius
GT.chassis.X_gear_1 = 2.65; -- front axle
GT.chassis.X_gear_2 = -2.59; -- rear axle
GT.chassis.Z_gear_1 = 1.02;
GT.chassis.Z_gear_2 = 1.07;

GT.enablePlayerCanDrive = false;
GT.warehouse = true; -- same setting as the DCS supply trucks

--Burning after hit
GT.visual.fire_size = 0.55; --relative burning size
GT.visual.fire_pos[1] = -1.6; -- center of burn at long axis shift(meters)
GT.visual.fire_pos[2] = 0.9; -- center of burn shift at vertical shift(meters)
GT.visual.fire_pos[3] = 0; -- center of burn at transverse axis shift(meters)
GT.visual.fire_time = 400; --burning time (seconds)

GT.Name = "Nike-Hercules Mag Entrance"
GT.DisplayName = _('Nike-Hercules Magazine Entrance')
GT.DisplayNameShort = _('Nike-Hercules Magazine')
GT.Rate = 5;

GT.DetectionRange  = 0;
GT.ThreatRange = 0;
GT.mapclasskey = "P0091000005";
GT.attribute = {wsType_Ground,wsType_Tank,wsType_NoWeapon,wsType_GenericVehicle,
				"Trucks",
				"CustomAimPoint",
				};
GT.category = "Unarmed";
GT.tags = { "Unarmed", "Support & Logistics" };
GT.Countries = {"USA","Belgium","Denmark","Germany","Greece","Italy","Japan","South Korea","The Netherlands","Norway","Spain","Turkey"};
