data modify storage sanguosha:runtime outcome set value {name:"本局结束"}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 1 run data modify storage sanguosha:runtime outcome.name set value "红队获胜"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 2 run data modify storage sanguosha:runtime outcome.name set value "蓝队获胜"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 3 run data modify storage sanguosha:runtime outcome.name set value "反贼获胜"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 4 run data modify storage sanguosha:runtime outcome.name set value "主公与忠臣获胜"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 5 run data modify storage sanguosha:runtime outcome.name set value "内奸独自获胜"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 1 run data modify storage sanguosha:runtime outcome.name set value "地主获胜"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 2 run data modify storage sanguosha:runtime outcome.name set value "农民获胜"
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"outcome.name",storage:"sanguosha:runtime",interpret:true,color:"green"}]
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:feedback/reveal_role
execute as @a[tag=sgs.audience] run function sanguosha:feedback/result_player
