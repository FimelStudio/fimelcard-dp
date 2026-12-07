data modify storage fimel_title:io text.extra append value {text:" · ",color:"white"}
data modify storage fimel_title:io text.extra append value {text:"",color:"aqua"}
$data modify storage fimel_title:io text.extra[-1].text set from entity @s data.sgs.equipment.$(slot).name
