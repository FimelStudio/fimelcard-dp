scoreboard players set #juxiang_taken sgs_ctx 0
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if data entity @s data.sgs.hero.skills[{key:"juxiang"}] unless score @s sgs_seat matches $(savage_user) run function sanguosha:ext/juxiang_take with storage sanguosha:runtime cleanup_card
