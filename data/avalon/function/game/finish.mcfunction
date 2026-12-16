execute unless score @s av_state matches 1..4 run return 0
function avalon:context
# 原中文：["：梅林"]
execute as @a[tag=av.audience,scores={av_role=1}] run tellraw @a[tag=av.audience] [{"selector":"@s"},{"translate":"fimel_card.game.16.avalon.game.finish.text_001","fallback":"：梅林","color":"aqua"}]
# 原中文：["：派西维尔"]
execute as @a[tag=av.audience,scores={av_role=2}] run tellraw @a[tag=av.audience] [{"selector":"@s"},{"translate":"fimel_card.game.16.avalon.game.finish.text_002","fallback":"：派西维尔","color":"aqua"}]
# 原中文：["：忠臣"]
execute as @a[tag=av.audience,scores={av_role=3}] run tellraw @a[tag=av.audience] [{"selector":"@s"},{"translate":"fimel_card.game.16.avalon.game.finish.text_003","fallback":"：忠臣","color":"green"}]
# 原中文：["：莫甘娜"]
execute as @a[tag=av.audience,scores={av_role=4}] run tellraw @a[tag=av.audience] [{"selector":"@s"},{"translate":"fimel_card.game.16.avalon.game.finish.text_004","fallback":"：莫甘娜","color":"red"}]
# 原中文：["：刺客"]
execute as @a[tag=av.audience,scores={av_role=5}] run tellraw @a[tag=av.audience] [{"selector":"@s"},{"translate":"fimel_card.game.16.avalon.game.finish.text_005","fallback":"：刺客","color":"red"}]
# 原中文：["：奥伯伦"]
execute as @a[tag=av.audience,scores={av_role=6}] run tellraw @a[tag=av.audience] [{"selector":"@s"},{"translate":"fimel_card.game.16.avalon.game.finish.text_006","fallback":"：奥伯伦","color":"red"}]
# 原中文：["：爪牙"]
execute as @a[tag=av.audience,scores={av_role=7}] run tellraw @a[tag=av.audience] [{"selector":"@s"},{"translate":"fimel_card.game.16.avalon.game.finish.text_007","fallback":"：爪牙","color":"red"}]
execute at @s run function avalon:hud/update
scoreboard players set @s av_state 5
scoreboard players set @s av_timer 100
scoreboard players add @s av_epoch 1
execute at @s run function avalon:reveal/start
execute as @a[tag=av.audience] run function avalon:player/clear
