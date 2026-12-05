data modify storage fimel_title:io text.extra append value {text:" · ",color:"dark_gray"}
data modify storage fimel_title:io text.extra append value {text:"",color:"gray"}
$data modify storage fimel_title:io text.extra[-1].text set from entity @s data.sgs.equipment.$(slot).name
