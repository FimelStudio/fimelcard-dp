execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 run return 0
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"ddz_feiyang_offer"} run return run function sanguosha:prompt/accept
function sanguosha:feedback/notice {"text":{"text":"飞扬只能在自己的判定阶段开始时发动；跋扈为锁定技，会自动生效。","color":"yellow"}}
function sanguosha:ddz/role
