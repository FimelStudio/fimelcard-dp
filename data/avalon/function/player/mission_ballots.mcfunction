data modify storage avalon:ballot code set value 30
# 原中文：["任务成功 · 按Q表决"]
data modify storage avalon:ballot label set value {"translate":"fimel_card.game.16.avalon.player.mission_ballots.label_001","fallback":"任务成功 · 按%1$s表决","with":[{"keybind":"key.drop"}]}
data modify storage avalon:ballot color set value "green"
data modify storage avalon:ballot item set value "lime_dye"
data modify storage avalon:ballot slot set value "hotbar.0"
function cardtable:i18n/call {"fn":"avalon:player/give_ballot","source":"storage","target":"avalon:ballot","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
data modify storage avalon:ballot code set value 31
# 原中文：["任务失败 · 按Q表决"]
data modify storage avalon:ballot label set value {"translate":"fimel_card.game.16.avalon.player.mission_ballots.label_002","fallback":"任务失败 · 按%1$s表决","with":[{"keybind":"key.drop"}]}
data modify storage avalon:ballot color set value "red"
data modify storage avalon:ballot item set value "red_dye"
data modify storage avalon:ballot slot set value "hotbar.1"
function cardtable:i18n/call {"fn":"avalon:player/give_ballot","source":"storage","target":"avalon:ballot","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["丢出绿/红染料完成表决，提交后两枚染料一起回收。"]
tellraw @s {"translate":"fimel_card.game.16.avalon.player.mission_ballots.text_001","fallback":"丢出绿/红染料完成表决，提交后两枚染料一起回收。",color:"yellow"}
# 原中文：["好人只能提交成功；坏人可以选择成功或失败。"]
tellraw @s {"translate":"fimel_card.game.16.avalon.player.mission_ballots.text_002","fallback":"好人只能提交成功；坏人可以选择成功或失败。",color:"gray"}
