execute if items entity @s hotbar.6 * unless items entity @s hotbar.6 *[minecraft:custom_data~{magical_athlete:{tool:1b}}] run return run function magical_athlete:direct/space_notice
# 原中文：["下一页〔Q〕"]
$item replace entity @s hotbar.6 with minecraft:paper[minecraft:item_model="minecraft:arrow",minecraft:custom_name={"translate":"fimel_card.game.23.magical_athlete.items.text_007","fallback":"下一页〔%1$s〕","with":[{"keybind":"key.drop"}],color:"yellow",italic:false},minecraft:custom_data={magical_athlete:{tool:1b,choice:1b,code:9999,epoch:$(epoch),table:$(table)}}]
