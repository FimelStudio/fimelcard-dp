execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if data entity @s data.sgs.hero.skills[{key:"xingshang"}] run function sanguosha:ext/xingshang_offer
