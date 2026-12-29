-- MIM-14 Nike-Hercules Missile Transporter

GT = {};
set_recursive_metatable(GT, GT_t.generic_wheel_vehicle)
set_recursive_metatable(GT.chassis, GT_t.CH_t.M818);

GT.visual.shape = "Nike_Msl_Transporter"
GT.visual.shape_dstr = "Nike_Msl_Transporter_destroyed"

GT.CustomAimPoint = {0, 1.8, 0}

--chassis
GT.swing_on_run = false
GT.chassis.life = 2;
GT.chassis.mass = 13500;
GT.chassis.length = 7.97;
GT.chassis.width = 2.46;
GT.chassis.max_road_velocity = 15.6; -- m/s
GT.chassis.r_max = 0.55; -- wheel radius
GT.chassis.X_gear_1 = 2.65; -- front axle
GT.chassis.X_gear_2 = -2.59; -- rear axle
GT.chassis.Z_gear_1 = 1.02;
GT.chassis.Z_gear_2 = 1.07;

--draw arguments in the model: 8 = wheels rolling, 9 = steering and trailer hinge
GT.animation_arguments.wheels_rotation = 8;
GT.animation_arguments.wheels_turn_angle = 9;

GT.driverViewPoint = {0.95, 2.25, -0.48};
GT.enablePlayerCanDrive = true;
GT.warehouse = true; -- same setting as the DCS supply trucks
GT.chassis.max_acceleration = 1.6;
GT.chassis.min_turn_radius = 12.5;

--Burning after hit
GT.visual.fire_size = 0.9; --relative burning size
GT.visual.fire_pos[1] = -6; -- center of burn at long axis shift(meters)
GT.visual.fire_pos[2] = 1.2; -- center of burn shift at vertical shift(meters)
GT.visual.fire_pos[3] = 0; -- center of burn at transverse axis shift(meters)
GT.visual.fire_time = 700; --burning time (seconds)

GT.Name = "Nike-Hercules Msl Transporter"
GT.DisplayName = _('Nike-Hercules Missile Transporter (M54 + M261A1)')
GT.DisplayNameShort = _('Nike-Hercules Transporter')
GT.Rate = 8;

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
