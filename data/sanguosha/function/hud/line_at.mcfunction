$data modify storage fimel_title:io x set value $(x)d
$data modify storage fimel_title:io y set value $(y)d
$data modify storage fimel_title:io origin set value "$(origin)"
$data modify storage fimel_title:io align set value "$(align)"
data modify storage fimel_title:io dx set value 0d
data modify storage fimel_title:io dy set value 0d
function fimel_title:new_part
data modify storage fimel_title:io neg_text_buffer[-1].extra[0].extra[{object:"player"}] set value {text:""}
data modify storage fimel_title:io text set value {text:""}
function fimel_title:new_text
