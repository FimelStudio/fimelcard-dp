scoreboard players operation #victim sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat
data modify storage sanguosha:fx subtitle set value {text:"你被技能选中：",color:"light_purple",extra:[]}
data modify storage sanguosha:fx subtitle.extra append value {nbt:"announced_skill.name",storage:"sanguosha:runtime"}
execute as @a[tag=sgs.audience] if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/target_player
