tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{text:" 阵亡。",color:"red"}]
scoreboard players operation #effect_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #effect_seat sgs_ctx at @s run function sanguosha:feedback/dead_player
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 1 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.caocao master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 2 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.simayi master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 3 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.xiahoudun master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 4 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.zhangliao master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 5 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.xuchu master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 6 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.guojia master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 7 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.zhenji master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 8 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.liubei master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 9 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.guanyu master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 10 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.zhangfei master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 11 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.zhugeliang master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 12 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.zhaoyun master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 13 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.machao master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 14 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.huangyueying master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 15 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.sunquan master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 16 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.ganning master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 17 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.lvmeng master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 18 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.huanggai master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 19 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.zhouyu master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 20 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.daqiao master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 21 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.luxun master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 22 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.sunshangxiang master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 23 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.huatuo master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 24 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.lvbu master @s ~ ~ ~ 0.65
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 25 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.death.diaochan master @s ~ ~ ~ 0.65
