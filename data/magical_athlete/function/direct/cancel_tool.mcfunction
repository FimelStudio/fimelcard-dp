execute if items entity @s hotbar.8 * unless items entity @s hotbar.8 *[minecraft:custom_data~{magical_athlete:{tool:1b}}] run return run function magical_athlete:direct/space_notice
# 原中文：["取消选中〔Q〕"]
$item replace entity @s hotbar.8 with minecraft:paper[minecraft:item_model="minecraft:barrier",minecraft:custom_name={"translate":"fimel_card.game.23.magical_athlete.items.text_001","fallback":"取消选中〔%1$s〕","with":[{"keybind":"key.drop"}],color:"red",italic:false},minecraft:custom_data={magical_athlete:{tool:1b,choice:1b,code:9998,epoch:$(epoch),table:$(table)}}]
