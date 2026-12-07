scoreboard players set #head_moved sk_ctx 0
$execute if items entity @s hotbar.$(slot) * store success score #head_moved sk_ctx run function skull:player/head_make_room with storage skull:controls
$execute if score #head_moved sk_ctx matches 1 run item replace entity @s hotbar.$(slot) with minecraft:air
$execute if items entity @s hotbar.$(slot) * run return 0
$item replace entity @s hotbar.$(slot) with minecraft:player_head[minecraft:profile={id:$(uuid)},minecraft:item_name=[$(name),{"translate":"fimel_card.game.09.skull.controls.head","fallback":" · %1$s翻此人的堆顶","with":[{"keybind":"key.drop"}]}],minecraft:custom_data={skull:{head:1b,table:$(table),epoch:$(epoch),owner:$(owner),target:$(target)}},minecraft:max_stack_size=1]
