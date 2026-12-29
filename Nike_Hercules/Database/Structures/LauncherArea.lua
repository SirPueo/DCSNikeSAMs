--Nike-Hercules launcher area buildings and site security

local function add_structure(f)
	if(f) then
		f.shape_table_data = 
		{
			{
				file  	    = f.ShapeName,
				life		= f.Life,
				username    = f.Name,
				desrt       = f.ShapeNameDestr or "self",
			    classname 	= f.classname   or "lLandVehicle",
				positioning = f.positioning or "BYNORMAL" -- {"BYNORMAL", "ONLYHEIGTH", "BY_XZ", "ADD_HEIGTH"}
			}
		}
		if f.ShapeNameDestr then
			f.shape_table_data[#f.shape_table_data + 1] = 
			{
				name  = f.ShapeNameDestr,
				file  = f.ShapeNameDestr,	
			}
		end
		
		
		f.mapclasskey = MapClassKey or "P0091000076";
		f.attribute = {wsType_Static, wsType_Standing}
		
		add_surface_unit(f)
		GT = nil;
	else
		error("Can't add structure")
	end;
end


add_structure({
Name 		 =  "NikeMslStorage",
DisplayName  = _("Nike Missile Storage Building"),
ShapeName	 =   "Nike_Msl_Storage",
ShapeNameDestr = "Nike_Msl_Storage_destroyed",
Life		 =  60,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "ONLYHEIGTH",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeAssemblyBldg",
DisplayName  = _("Nike Missile Assembly Building"),
ShapeName	 =   "Nike_Assembly_Bldg",
ShapeNameDestr = "Nike_Assembly_Bldg_destroyed",
Life		 =  50,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "ONLYHEIGTH",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeWarheadBldg",
DisplayName  = _("Nike Warhead Building (bermed)"),
ShapeName	 =   "Nike_Warhead_Bldg",
ShapeNameDestr = "Nike_Warhead_Bldg_destroyed",
Life		 =  70,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "ONLYHEIGTH",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeGuardTower",
DisplayName  = _("Nike Guard Tower"),
ShapeName	 =   "Nike_Guard_Tower",
ShapeNameDestr = "Nike_Guard_Tower_destroyed",
Life		 =  6,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "ONLYHEIGTH",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeDoubleFence",
DisplayName  = _("Nike Double Fence 20 m"),
ShapeName	 =   "Nike_Double_Fence",
ShapeNameDestr = "Nike_Double_Fence_destroyed",
Life		 =  3,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "BYNORMAL",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeDoubleFenceCorner",
DisplayName  = _("Nike Double Fence Corner"),
ShapeName	 =   "Nike_Double_Fence_Corner",
ShapeNameDestr = "Nike_Double_Fence_Corner_destroyed",
Life		 =  3,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "BYNORMAL",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeFenceGate",
DisplayName  = _("Nike Double Fence Gate"),
ShapeName	 =   "Nike_Fence_Gate",
ShapeNameDestr = "Nike_Fence_Gate_destroyed",
Life		 =  3,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "BYNORMAL",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeGuardhouse",
DisplayName  = _("Nike Guardhouse"),
ShapeName	 =   "Nike_Guardhouse",
ShapeNameDestr = "Nike_Guardhouse_destroyed",
Life		 =  12,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "ONLYHEIGTH",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeDogKennels",
DisplayName  = _("Nike Dog Kennels"),
ShapeName	 =   "Nike_Dog_Kennels",
ShapeNameDestr = "Nike_Dog_Kennels_destroyed",
Life		 =  5,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "BYNORMAL",
SeaObject    = 	false,
isPutToWater =  false,
})

add_structure({
Name 		 =  "NikeBlastDeflector",
DisplayName  = _("Nike Blast Deflector"),
ShapeName	 =   "Nike_Blast_Deflector",
ShapeNameDestr = "Nike_Blast_Deflector_destroyed",
Life		 =  20,
Rate		 =  10,
category     =  'Fortification',
positioning  =  "BYNORMAL",
SeaObject    = 	false,
isPutToWater =  false,
})
