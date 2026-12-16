$execute store result score #due ca_ctx run data get entity @e[tag=ca.current,limit=1] data.catan.p$(side).discard_due
# 原中文：["你无需弃牌：等待其他玩家完成"]
execute if score #due ca_ctx matches 0 run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score #due ca_ctx matches 0 run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.21.catan.feedback.discard_status_read.text_001","fallback":"你无需弃牌：等待其他玩家完成"}
# 原中文：["你需要弃牌：资源按Q加入，选满自动提交"]
execute if score #due ca_ctx matches 1.. run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score #due ca_ctx matches 1.. run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.21.catan.feedback.discard_status_read.text_002","fallback":"你需要弃牌：资源按%1$s加入，选满自动提交","with":[{"keybind":"key.drop"}]}
