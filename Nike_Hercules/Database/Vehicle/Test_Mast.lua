-- MIM-14 Nike-Hercules Radar Test Mast

GT = {};
set_recursive_metatable(GT, GT_t.generic_stationary)
set_recursive_metatable(GT.chassis, GT_t.CH_t.MAZ543M);

GT.visual.shape = "Nike_Test_Mast"
GT.visual.shape_dstr = "Nike_Test_Mast_destroyed"

GT.CustomAimPoint = {0, 2, 0}

--chassis
GT.swing_on_run = false
GT.chassis.life = 1;

--Burning after hit
GT.visual.fire_size = 0.3; --relative burning size
GT.visual.fire_pos[1] = 0; -- center of burn at long axis shift(meters)
GT.visual.fire_pos[2] = 0.3; -- center of burn shift at vertical shift(meters)
GT.visual.fire_pos[3] = 0; -- center of burn at transverse axis shift(meters)
GT.visual.fire_time = 120; --burning time (seconds)

GT.Name = "Nike-Hercules Test Mast"
GT.DisplayName = _('Nike-Hercules Radar Test Mast')
GT.DisplayNameShort = _('Nike-Hercules Test Mast')
GT.Rate = 3;

GT.DetectionRange  = 0;
GT.ThreatRange = 0;
GT.mapclasskey = "P0091000212";
GT.attribute = {wsType_Ground,wsType_SAM,wsType_NoWeapon,wsType_GenericVehicle,
				"AD Auxillary Equipment",
				"CustomAimPoint",
				};
GT.category = "Air Defence";

GT.Countries = {"USA","Belgium","Denmark","Germany","Greece","Italy","Japan","South Korea","The Netherlands","Norway","Spain","Turkey"};
