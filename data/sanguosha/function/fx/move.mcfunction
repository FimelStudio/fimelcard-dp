$tp @e[type=minecraft:item_display,tag=sgs.fx_display,limit=1] ~$(x) ~$(y) ~$(z) facing ~$(sx) ~1.35 ~$(sz)
$data merge entity @e[type=minecraft:item_display,tag=sgs.fx_display,limit=1] {start_interpolation:0,transformation:{scale:[$(scale)f,$(scale)f,$(scale)f]}}
