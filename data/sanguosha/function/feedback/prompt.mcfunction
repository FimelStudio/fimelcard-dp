scoreboard players operation #prompt_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need
data modify storage sanguosha:hud prompt_text set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.prompt_text
execute as @a[tag=sgs.audience] if score @s sgs_seat = #prompt_seat sgs_ctx run function sanguosha:feedback/prompt_notice with storage sanguosha:hud
