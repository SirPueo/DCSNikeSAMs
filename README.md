# DCS MIM-14 Nike Hercules System
## Introduction
This mod adds a MIM-14 Nike Hercules system to DCS World, with its missiles, launchers, radars, control trailers, underground launching sections and support equipment. The Nike Hercules is a command-guided, long-range, high-altitude anti-aircraft missile operated from the late 1950s to late 1980s.

**Current version: 0.4.3**

## AI Usage Disclosure
Parts of this mod were made with generative AI. I used Claude, an AI model made by Anthropic, for the update from v0.1.2 to v0.4.3. No AI tools were used in v0.1.2 or earlier.

**Made by me (SirPueo):**
- The original mod up to v0.1.2, including its models, textures, unit files, and missile, radar and sensor values
- The direction of the update, including which features to add and what to correct
- Testing in DCS World. Claude cannot run DCS, so it only checked files and rendered previews outside the game.

**Made with Claude, at my direction:**
- **3D models:** the BCT, RCT and LCT trailers, the Interconnection and Power Buildings and the connection rail were rebuilt from scratch. The launchers, radars, tower and missiles are my original models with added detail.
- **New units:** the models, textures and unit files for all of the support equipment, buildings and security items, the underground sections and the Magazine Entrance
- **Textures and liveries:** new textures for my original models (the missiles keep my original paint), and the ground color options
- **Animations and wrecks:** the launcher and underground elevator animations, and the destroyed models
- **Settings:** the launcher raising and reload times
- **Documentation:** the PDF guide and the update of this readme

The missile flight performance, radar and sensor values are unchanged from my v0.1.2 release.

Claude worked from reference photos and manuals where they were available. No photos were available for the frequency converter, guard tower, dog kennels, blast deflector and mobile launcher running gear, so treat those as representative designs and not as accurate copies.

## What's New Since v0.1.2
- Launchers start with the missile lowered and raise it when the group's alarm state goes to red
- Underground launching sections with an animated elevator, plus a Magazine Entrance that reloads launchers
- Support vehicles, power equipment, launching area buildings, fencing and a mobile launcher
- Rebuilt or more detailed models, new textures, and destroyed models
- Launchers reload in 10 minutes (previously 2 hours) with a supply unit nearby

## Install
1. Download the mod from the [Releases page](https://github.com/SirPueo/DCSNikeSAMs/releases).
2. Close DCS. If you have an older version, delete its `Nike_Hercules` folder first. Do not copy over it, because leftover textures can show up on the new models.
3. Extract the `Nike_Hercules` folder into **C:\Users\Username\Saved Games\DCS\Mods\tech**

The PDF guide on the same page covers every unit, how to build a site and troubleshooting.

<img width="800" alt="Fenced site with HIPAR, guard tower and warhead building" src="images/site-overview.jpg" />

<img width="800" alt="Nike Hercules launch" src="images/launch.jpg" />

<img width="800" alt="Underground section with all four missiles raised" src="images/underground-ready.jpg" />

<img width="800" alt="Missile closing on high-altitude aircraft" src="images/intercept.jpg" />

## Equipment Overview
### MIM-14B/C

<img width="800" alt="Missile in flight after booster separation" src="images/missile-in-flight.jpg" />

The Nike Hercules Missile is a two-stage missile. The missile is launched nearly vertically by the booster stage motor. The booster stage lasts for 3.4 seconds and propels the missile without guidance to above one mile. The booster will fall away due to aerodynamic drag following booster motor burn-out.

Following booster motor separation, in reality, depending on target range and altitude, the missile will either ignite the 29 second sustainer motor immediately or after a 5.6 second delay (9 seconds after lift-off). The delayed ignition allows for the missile to execute a tighter turn towards the target for low altitude or short range targets.
The sustainer motor may ignite immediately following booster separation or after the missile completes its turn toward the target.

Documentation indicates that variants of the MIM-14 had g-limits of 7g with upgrades to 10g later in service.

**Performance Specs:**
- Maximum effective range: 200,000 yards (98.7 nmi, 182.8 km)
- Minimum effective range: 33,500 yards (16.5 nmi, 30.6 km)

**Mod Simplifications (This mod combines the two performance variations into two missile variants):**
- The MIM-14B missiles are limited to 7g and do not include the sustainer motor delay.
- The MIM-14C missiles are limited to 10g and include the sustainer motor delay.
- The MTR, TTR, and TRR all track the target aircraft. I was unable to find a way to get the MTR to track the missile so I just have it track the target.
- The maximum range is set to 155 km (84 nmi) and the minimum range to 6.5 km (3.5 nmi). Targets closer than that can't be hit, because the missile can't turn tightly enough.

### Launchers
Each single launcher holds one missile. It starts lowered on alarm state green and takes 20 seconds to raise on red.

<img width="800" alt="Launchers lowered on alarm state green" src="images/launchers-lowered.jpg" />

<img width="800" alt="Launchers raised on alarm state red" src="images/launchers-raised.jpg" />

| Launcher | Missile | Countries |
| --- | --- | --- |
| Single Launcher_B | MIM-14B | All 12 |
| Single Launcher_B (GER) | MIM-14B, German markings | USA, Germany |
| Single Launcher_C | MIM-14C | All 12 |
| Single Launcher_C (NL) | MIM-14C, Dutch markings | USA, The Netherlands |
| Mobile Launcher_C | MIM-14C | All 12 |

The 12 countries are the USA, Belgium, Denmark, Germany, Greece, Italy, Japan, South Korea, the Netherlands, Norway, Spain and Turkey.

- Launchers need an MTR and a TTR in the same group, either both open or both covered. The MTR and TTR need the RCT. If the MTR is destroyed, the site stops firing.
- A 5-ton truck parked beside an empty launcher reloads it. The reload time is set to 10 minutes.

**Mod Simplifications:**
- The Mobile Launcher_C has wheels but can't drive.

### Underground Launching Sections
| | |
| --- | --- |
| <img width="480" alt="Missile up on the elevator" src="images/underground-1-elevator.jpg" /><br>1. The elevator brings up a missile | <img width="480" alt="Missile at the far launcher" src="images/underground-2-slide.jpg" /><br>2. The missile slides to its launcher |
| <img width="480" alt="First missile raised, second one sliding" src="images/underground-3-raising.jpg" /><br>3. It raises while the next one follows | <img width="480" alt="All four missiles raised" src="images/underground-4-ready.jpg" /><br>4. All four are ready to fire |

Many Nike sites stored their missiles in an underground magazine and brought them up on an elevator. Each section is one unit with four launchers and four missiles, and comes in the same B, B (GER), C and C (NL) versions as the single launchers.

- On alarm state green, the doors are closed and all four missiles are below ground.
- On red, the missiles come up one at a time, slide along the rails to their launchers and raise. The full sequence is set to 3.5 minutes, so set the alarm state to red early.
- Grass, desert, snow and concrete liveries help match the ground around the section.
- Place it on flat ground. With its earth bank it covers about 55 by 42 m.

**Magazine Entrance:** a separate unit, listed under Unarmed, that reloads nearby launchers like the 5-ton truck. Its liveries match the underground sections. Keep it off the side the blast deflectors face, and don't give it a route.

<img width="800" alt="Underground section and Magazine Entrance in snow liveries" src="images/underground-snow.jpg" />

*Underground section with its doors closed and the Magazine Entrance, both in the snow livery*

**Mod Simplifications:**
- DCS counts each section as one unit, so destroying it takes out all four launchers.
- The elevator does not run again for a reload. New missiles appear on the raised launchers.

### AN/MPQ-43 HIPAR (high power acquisition radar)

![HIPAR](https://ed-thelen.org/hipar_station.gif)
<img width="700" alt="HIPAR in DCS" src="images/hipar.jpg" />

The primary function of the HIPAR system is to locate, interrogate, and designate, to the target track radar (TTR), targets in the area defended by the improved Hercules system. The HIPAR system can detect aircraft and tactical ballistic missile targets.

**Performance Specs:**
- Elevation: 0 to 60 deg., 151,000ft, 46km altitude
- Horizontal Coverage: 350,000 yards (172nmi, 320km) range
- Antenna Speed: 6.6 and 10 RPM
- RF Freq Range: 1.35 - 1.45 GHz

**Mod Simplifications:**
- Listed in the mission editor as AN/FPS-71
- Antenna Speed: 7.5 RPM

### LOPAR (low power acquisition radar)

![LOPAR](https://ed-thelen.org/LOPAR-ORD.jpg)
<img width="700" alt="LOPAR in DCS" src="images/lopar.jpg" />

The LOPAR was the ACQ radar from Ajax, retained for Hercules and renamed to LOPAR. Targets identified with the more powerful HIPAR would then be picked up on the LOPAR which would interrogate with its IFF system.

- Beam Angle: 1.4 deg Azimuth
- Elevation: 2 to 22 deg. 
- Antenna Speed: 5, 10 and 15 RPM
- RF Freq. Range: 3.1 - 3.4 GHz 

**Mod Simplifications:**
- Antenna Speed: 10 RPM

### MTR/TTR (Missile Tracking Radar/Target Tracking Radar)

![MTR/TTR](https://ed-thelen.org/pics5/Nike_Missile_Site_SF-88_HercTracking.jpg)
<img width="700" alt="MTR/TTR in DCS" src="images/mtr-ttr.jpg" />

The LOPAR provided rough range, azimuth and limited altitude or elevation information to the operators of the Target Tracking Radar (TTR), who would manually slew the TTR onto the target. Once locked-on, tracking was automatic.

The MTR tracks the position of the missile from launch, enabling the ground based system to calculate the necessary steering and fuzing commands for the missile to intercept the target tracked by the TTR. To facilitate missile tracking, in reality, the MTR must have uninterrupted line of sight from launch to target intercept.

Both a covered and uncovered variant are available as of V0.1.2

**Performance Specs:**
- Freq. Range: 8.5 - 9.6 GHz 

### TRR (Target Ranging Radar)

![TRR](https://ed-thelen.org/trr_ant.jpg)
<img width="700" alt="TRR in DCS" src="images/trr.jpg" />

The Target Ranging Radar (TRR) was used to counter jamming techniques used against monopulse radars like the Target Tracking Radar (TTR). Jammers can disrupt range measurements by sending false signals, but the TRR countered this by rapidly switching between widely spaced frequencies, making it difficult to jam effectively. While TRR handled range, the TTR could still track targets in azimuth and elevation and was upgraded with a "home-on-jam" mode to track jamming signals directly.

Both a covered and uncovered variant are available as of V0.1.2

**Performance Specs:**
- Freq. Range: 15.7 to 17.5 GHz 

### LCT (Launch Control Trailer)

![LCT](https://ed-thelen.org/LaunchControlTrailer-.jpg)
<img width="700" alt="LCT with a diesel generator in DCS" src="images/lct.jpg" />

### BCT (Battery Control Trailer)

![BCT](https://ed-thelen.org/FM44-80-trailerComputer-.png)
<img width="430" alt="BCT in DCS" src="images/bct.jpg" />

### RCT (Radar Control Trailer)

![RCT](https://ed-thelen.org/FM44-80-RadarTrailer-Target-.png)
<img width="650" alt="RCT in DCS" src="images/rct.jpg" />

### Other Buildings
**Interconnection Building**

![ICB](https://nikemissile.org/ifcsketvch.jpg)
<img width="800" alt="Interconnection Building between the BCT and RCT" src="images/interconnection-building.jpg" />

**Power Building**

![Power Building](https://www.nikemissile.org/Generators/launcher.jpg)
<img width="700" alt="Power Building in DCS" src="images/power-building.jpg" />

**Elevation Tower**

![Elevation Tower](https://th.bing.com/th/id/R.b4860ea3ad21dc50d522e3fb3c5cc3e9?rik=2tbN5ty1IcaEbQ&riu=http%3a%2f%2fnikeordnance.nikemissile.org%2fHiparMtr2.jpg&ehk=R26niUUchIdtbRuMLz7ULyPlQrOE9n%2fFZS5xlK4r%2fv4%3d&risl=&pid=ImgRaw&r=0)
<img width="660" height="821" alt="Screen_250729_191856" src="https://github.com/user-attachments/assets/f7d513f7-17e5-4f44-9362-1721588e46f5" />

*This screenshot shows the v0.1.2 model.*

### Support Equipment
<img width="800" alt="Missile transporter on the road" src="images/missile-transporter.jpg" />

None of these are required for the site to fire.

- **Vehicles:** M54 5-ton truck, missile transporter (M54 towing an M261A1 trailer) and a parked M261A1 missile trailer
- **Power and test:** 60 kW diesel generator, 400 Hz frequency converter and radar test mast
- **Launching area buildings:** missile storage, missile assembly and a bermed warhead building
- **Security:** guard tower, guardhouse, dog kennels, and double fencing in straight, corner and gate pieces
- **Launcher fittings:** blast deflector and launcher connection rail

The buildings, security items and launcher fittings are static objects under Fortifications.

### Site Layout

<img width="800" alt="Example site in DCS" src="images/site-layout.jpg" />

![System Overview](https://nikemissile.org/herc_system/page4.jpg)

## References
- https://nikemissile.org/
- https://ed-thelen.org/

## SEAD DCS-isms
- All radars display as unknown symbol
<img width="2560" height="1440" alt="Screen_250729_203735" src="https://github.com/user-attachments/assets/4b294b58-0180-4e47-963c-a5666d309486" />

- Shrikes with Mk22, Mk25, and Mk50 guidance units will have tone and track
- F-16C HARM appears to be unable to acquire in HAS or with HTS
- F/A-18C HARM works in TOO and SP
- SU-25T ARMs work normally

## Missing features
- Nuclear warhead (currently using a rough approximation of the conventional warhead)
- Refined missile performance (missile may be overperforming, likely having too little drag)
- MTR tracking the missile instead of the target

## Site Template
This template places a full site with 12 Launcher_C launchers. Back up your templates file, then add the following inside its main table:

**C:\Users\Username\Saved Games\DCS\MissionEditor\templates.lua**

```lua
["Nike Hercules Site"] = 
	{
		["type"] = "vehicle",
		["name"] = "Nike Hercules Site",
		["country"] = 2,
		["units"] = 
		{
			[1] = 
			{
				["dx"] = 0,
				["dy"] = 0,
				["name"] = "Nike-Hercules RCT",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [1]
			[2] = 
			{
				["dx"] = -0.20792494999478,
				["dy"] = -8.8510406699497,
				["name"] = "Nike-Hercules Int Bldg",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [2]
			[3] = 
			{
				["dx"] = 0.057747870043386,
				["dy"] = -17.581716589979,
				["name"] = "Nike-Hercules BCT",
				["skill"] = "Average",
				["heading"] = 3.1415926535898,
			}, -- end of [3]
			[4] = 
			{
				["dx"] = 37.047369440028,
				["dy"] = -8.9008290499914,
				["name"] = "HIPAR",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [4]
			[5] = 
			{
				["dx"] = 84.17386356002,
				["dy"] = -8.4945661699167,
				["name"] = "Nike-Hercules LOPAR",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [5]
			[6] = 
			{
				["dx"] = 35.76298968005,
				["dy"] = -98.526153129991,
				["name"] = "Nike-Hercules MTR",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [6]
			[7] = 
			{
				["dx"] = 37.812365570047,
				["dy"] = 88.59092401003,
				["name"] = "Nike-Hercules TRR",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [7]
			[8] = 
			{
				["dx"] = 36.490441490023,
				["dy"] = 175.46434802003,
				["name"] = "Nike-Hercules TTR",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [8]
			[9] = 
			{
				["dx"] = 36.387112850032,
				["dy"] = 6.6116916600149,
				["name"] = "Nike-Hercules Pwr Bldg",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [9]
			[10] = 
			{
				["dx"] = 922.57064177003,
				["dy"] = 158.80585192004,
				["name"] = "Nike-Hercules LCT",
				["skill"] = "Average",
				["heading"] = 0,
			}, -- end of [10]
			[11] = 
			{
				["dx"] = 1032.38603811,
				["dy"] = 131.12615085009,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [11]
			[12] = 
			{
				["dx"] = 1032.41448669,
				["dy"] = 119.83472567005,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [12]
			[13] = 
			{
				["dx"] = 1032.5355274,
				["dy"] = 108.46048259002,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [13]
			[14] = 
			{
				["dx"] = 1032.4506009,
				["dy"] = 97.074781200034,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [14]
			[15] = 
			{
				["dx"] = 1041.47117867,
				["dy"] = 520.6811131601,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [15]
			[16] = 
			{
				["dx"] = 1041.40049145,
				["dy"] = 531.40419989999,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [16]
			[17] = 
			{
				["dx"] = 1041.47117867,
				["dy"] = 542.33049980004,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [17]
			[18] = 
			{
				["dx"] = 1041.47117867,
				["dy"] = 553.15519312001,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [18]
			[19] = 
			{
				["dx"] = 1027.96330139,
				["dy"] = -361.55355164001,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [19]
			[20] = 
			{
				["dx"] = 1028.12072357,
				["dy"] = -372.71690892999,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [20]
			[21] = 
			{
				["dx"] = 1028.12072357,
				["dy"] = -383.54160224996,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [21]
			[22] = 
			{
				["dx"] = 1028.12072357,
				["dy"] = -394.36629556993,
				["name"] = "Nike Hercules ln_C",
				["skill"] = "Average",
				["heading"] = 4.7123889803847,
			}, -- end of [22]
		}, -- end of ["units"]
	}, -- end of ["Nike Hercules Site"]
```
