-- MIM-14 Nike-Hercules Missile Trailer

GT = {};
set_recursive_metatable(GT, GT_t.generic_stationary)
set_recursive_metatable(GT.chassis, GT_t.CH_t.MAZ543M);

GT.visual.shape = "Nike_Msl_Trailer"
GT.visual.shape_dstr = "Nike_Msl_Trailer_destroyed"

GT.CustomAimPoint = {0, 1.8, 0}

--chassis
GT.swing_on_run = false
GT.chassis.life = 1.5;

--Burning after hit
GT.visual.fire_size = 0.8; --relative burning size
GT.visual.fire_pos[1] = 0; -- center of burn at long axis shift(meters)
GT.visual.fire_pos[2] = 1.2; -- center of burn shift at vertical shift(meters)
GT.visual.fire_pos[3] = 0; -- center of burn at transverse axis shift(meters)
GT.visual.fire_time = 700; --burning time (seconds)

GT.Name = "Nike-Hercules Msl Trailer"
GT.DisplayName = _('Nike-Hercules Missile Trailer M261A1 (parked)')
GT.DisplayNameShort = _('Nike-Hercules Msl Trailer')
GT.Rate = 6;

GT.DetectionRange  = 0;
GT.ThreatRange = 0;
GT.mapclasskey = "P0091000212";
GT.attribute = {wsType_Ground,wsType_SAM,wsType_NoWeapon,wsType_GenericVehicle,
				"Trucks",
				"CustomAimPoint",
				};
GT.category = "Air Defence";

GT.Countries = {"USA","Belgium","Denmark","Germany","Greece","Italy","Japan","South Korea","The Netherlands","Norway","Spain","Turkey"};
