execute unless score @s av_state matches 1..3 run return 0
effect clear @a[tag=av.audience,scores={av_selected=1}] minecraft:glowing
scoreboard players set @s av_state 4
scoreboard players set @a[tag=av.audience] av_target 0
# 原中文：["刺客翻牌：","。其他操作已停止，讨论后由刺客选择目标。"]
tellraw @a[tag=av.audience] [{"translate":"fimel_card.game.16.avalon.game.assassination.text_001","fallback":"刺客翻牌：",color:"red"},{selector:"@a[tag=av.audience,scores={av_role=5}]"},{"translate":"fimel_card.game.16.avalon.game.assassination.text_002","fallback":"。其他操作已停止，讨论后由刺客选择目标。"}]
function avalon:game/refresh
