scoreboard players operation #button av_ctx = #nonce av_ctx
$scoreboard players add #button av_ctx $(code)
execute store result storage avalon:ui button int 1 run scoreboard players get #button av_ctx
# 原中文：["$(label)"]
$data modify storage avalon:ui label set value {"translate":"fimel_card.game.16.avalon.dialog.button.label_001","fallback":"%1$s","with":[$(label)]}
function cardtable:i18n/call {"fn":"avalon:dialog/append_button","source":"storage","target":"avalon:ui","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
