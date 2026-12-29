-- MIM-14 Nike-Hercules Frequency Converter

GT = {};
set_recursive_metatable(GT, GT_t.generic_stationary)
set_recursive_metatable(GT.chassis, GT_t.CH_t.MAZ543M);

GT.visual.shape = "Nike_Freq_Converter"
GT.visual.shape_dstr = "Nike_Freq_Converter_destroyed"

GT.CustomAimPoint = {0, 1.1, 0}

--chassis
GT.swing_on_run = false
GT.chassis.life = 2;

--Burning after hit
GT.visual.fire_size = 0.5; --relative burning size
GT.visual.fire_pos[1] = 0; -- center of burn at long axis shift(meters)
GT.visual.fire_pos[2] = 0.8; -- center of burn shift at vertical shift(meters)
GT.visual.fire_pos[3] = 0; -- center of burn at transverse axis shift(meters)
GT.visual.fire_time = 400; --burning time (seconds)

GT.Name = "Nike-Hercules Freq Converter"
GT.DisplayName = _('Nike-Hercules 400 Hz Frequency Converter')
GT.DisplayNameShort = _('Nike-Hercules Freq Conv')
GT.Rate = 4;

GT.DetectionRange  = 0;
GT.ThreatRange = 0;
GT.mapclasskey = "P0091000212";
GT.attribute = {wsType_Ground,wsType_SAM,wsType_NoWeapon,wsType_GenericVehicle,
				"AD Auxillary Equipment",
				"CustomAimPoint",
				};
GT.category = "Air Defence";

GT.Countries = {"USA","Belgium","Denmark","Germany","Greece","Italy","Japan","South Korea","The Netherlands","Norway","Spain","Turkey"};
