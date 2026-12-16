data modify storage ito:hud answer set value {text:"",color:"white",extra:[{text:"["},{text:""},{text:"]"}]}
data modify storage ito:hud answer.extra[1].text set from entity @s data.description
# 原中文：["尚未描述"]
execute if data entity @s {data:{description:""}} run function cardtable:i18n/clear_content {"source":"storage","target":"ito:hud","path":"answer.extra[1]"}
execute if data entity @s {data:{description:""}} run data modify storage ito:hud answer.extra[1] merge value {"translate":"fimel_card.game.19.ito.hud.card.text_001","fallback":"尚未描述"}
execute if score @s it_used matches 2.. run data modify storage ito:hud answer.color set value "dark_gray"
data modify storage fimel_title:io text.extra append from storage ito:hud answer
