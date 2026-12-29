-- MIM-14B underground launching section (four launchers, one of them on the magazine elevator, in one unit)
-- By SirPueo


GT = {};
GT_t.ws = 0;
set_recursive_metatable(GT, GT_t.generic_stationary);
--set_recursive_metatable(GT.chassis, GT_t.CH_t.STATIC);
set_recursive_metatable(GT.chassis, GT_t.CH_t.MAZ543M);
GT.chassis.life = 4;

GT.visual.shape = "Nike_UG_Section";
GT.visual.shape_dstr = "Nike_UG_Section_destroyed";

--chassis

GT.sensor = {};
set_recursive_metatable(GT.sensor, GT_t.SN_visual);
GT.sensor.height = 8.225;

--Burning after hit
GT.visual.fire_size = 1.1; --relative burning size
GT.visual.fire_pos[1] = -4; -- center of burn at long axis shift(meters)
GT.visual.fire_pos[2] = 0.8; -- center of burn shift at vertical shift(meters)
GT.visual.fire_pos[3] = 0; -- center of burn at transverse axis shift(meters)
GT.visual.fire_time = 1100; --burning time (seconds)

--argument 3 plays the whole loading sequence. 0 = alarm state green: doors closed, all four missiles below
--1 = alarm state red: all four missiles up, slid onto their launchers and raised
--order: far launcher, next launcher, launcher on the other side, then the one on the elevator
GT.animation_arguments = GT.animation_arguments or {};
GT.animation_arguments.alarm_state = 3;
GT.toggle_alarm_state_interval = 210; --seconds for the whole sequence, up or down. Lower = faster; the section cannot fire until it ends

-- weapon systems

GT.WS = {};
GT.WS.maxTargetDetectionRange = 250000;

local ws = GT_t.inc_ws();
GT.WS[ws] = {};
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.NikeHerculesB);
GT.WS[ws].pos = {0, 0, 0};
GT.WS[ws].LN[1].ECM_K = -1;
GT.WS[ws].LN[1].beamWidth = 0.0;
GT.WS[ws].LN[1].barrels_reload_type = 3; -- BarrelsReloadTypes.SEQUENTIALY
GT.WS[ws].LN[1].depends_on_unit = {{{"Nike-Hercules MTR","Nike-Hercules TTR"},},{{"Nike-Hercules MTR_Covered","Nike-Hercules TTR_Covered"},},};
GT.WS[ws].LN[1].reactionTime = 6;
GT.WS[ws].LN[1].max_number_of_missiles_channels = 1; -- one TTR/MTR pair guides one missile at a time
GT.WS[ws].LN[1].PL[1].ammo_capacity = 4;
GT.WS[ws].LN[1].PL[1].shot_delay = 10;
GT.WS[ws].LN[1].PL[1].reload_time = 600; -- 10 minutes
GT.WS[ws].LN[1].BR = {
	{connector_name = 'connector_1', drawArgument = 4}, -- on the elevator
	{connector_name = 'connector_2', drawArgument = 6},
	{connector_name = 'connector_3', drawArgument = 7},
	{connector_name = 'connector_4', drawArgument = 8},
};

GT.Name = "Nike Hercules UG_Section_B";
GT.DisplayName = _('Nike Hercules Underground Section_B');
GT.DisplayNameShort = _("Nike Hercules UG_B");
GT.Rate = 10;
GT.DetectionRange  = 0;
GT.ThreatRange = GT.WS[1].LN[1].distanceMax;
GT.mapclasskey = "P0091000079";
GT.attribute = {wsType_Ground,wsType_SAM,wsType_Miss,WSTYPE_PLACEHOLDER,
				"AA_missile",
				"SAM LL",
				};
GT.category = "Air Defence";
GT.tags  =
{
    "Air Defence",
	"Launcher",
};
GT.Countries = {"USA","Belgium","Denmark","Germany","Greece","Italy","Japan","South Korea","The Netherlands","Norway","Spain","Turkey"};
