execute unless data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play run return 0
data modify storage sanguosha:visual last set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play
function sanguosha:i18n/call {"fn":"sanguosha:inspect/last_image","source":"storage","target":"sanguosha:visual","path":"last","prefix":"last.","label":0,"line_count":0,"count_text":0,"name":0,"estimate_note":0,"description":0,"public_label":1}
function sanguosha:ui/show with storage sanguosha:ui dialog
