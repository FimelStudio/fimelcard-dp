execute if items entity @s hotbar.6 * unless items entity @s hotbar.6 *[minecraft:custom_data~{magical_athlete:{tool:1b}}] run return run function magical_athlete:direct/space_notice
# 原中文：["查看全部候选能力〔Q〕"]
$item replace entity @s hotbar.6 with minecraft:paper[minecraft:item_model="minecraft:book",minecraft:custom_name={"translate":"fimel_card.game.23.magical_athlete.items.text_010","fallback":"查看全部候选能力〔%1$s〕","with":[{"keybind":"key.drop"}],color:"aqua",italic:false},minecraft:custom_data={magical_athlete:{tool:1b,choice:1b,code:9997,epoch:$(epoch),table:$(table)}}]
