execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute if data storage sanguosha:runtime frame{skill:"spear"} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"spear"} run return 0
# 原中文：["你的武将没有这个技能。"]
$execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"$(skill)"}] unless data storage sanguosha:runtime frame{skill:"spear"} unless data storage sanguosha:runtime frame{skill:"halberd"} unless data storage sanguosha:runtime frame{skill:"huangtian"} unless data storage sanguosha:runtime frame{skill:"zhiba"} as @a[tag=sgs.operator,limit=1] run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.skill.activate.text_001","fallback":"你的武将没有这个技能。","color":"red"}}
# 原中文：["主动技能只能在自己的出牌阶段使用。"]
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn as @a[tag=sgs.operator,limit=1] run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.skill.activate.text_002","fallback":"主动技能只能在自己的出牌阶段使用。","color":"red"}}
# 原中文：["主动技能只能在自己的出牌阶段使用。"]
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 4 as @a[tag=sgs.operator,limit=1] run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.skill.activate.text_002","fallback":"主动技能只能在自己的出牌阶段使用。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0] run return 0
execute if data storage sanguosha:runtime frame{skill:"halberd"} run return run function sanguosha:skill/halberd_start
# 原中文：["这个技能本出牌阶段已经使用过。"]
$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.used[{key:"$(skill)"}] as @a[tag=sgs.operator,limit=1] run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.skill.activate.text_003","fallback":"这个技能本出牌阶段已经使用过。","color":"red"}}
execute if data storage sanguosha:runtime frame{skill:"qiangxi"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"tianyi"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"quhu"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"luanji"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"duanliang"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"lianhuan"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"shuangxiong"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"huangtian"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"zhiba"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"tiaoxin"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"luanwu"} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"kurou"} run return run function sanguosha:skill/apply_kurou with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{skill:"wusheng"} run return run function sanguosha:skill/cast_mode {kind:1}
execute if data storage sanguosha:runtime frame{skill:"longdan"} run return run function sanguosha:skill/cast_mode {kind:1}
execute if data storage sanguosha:runtime frame{skill:"qixi"} run return run function sanguosha:skill/cast_mode {kind:8}
execute if data storage sanguosha:runtime frame{skill:"guose"} run return run function sanguosha:skill/cast_mode {kind:19}
execute if data storage sanguosha:runtime frame{skill:"jijiang"} run return run function sanguosha:lord/jijiang_active with storage sanguosha:runtime frame
$execute unless data storage sanguosha:catalog skill_specs.$(skill) run return 0
function sanguosha:skill/select with storage sanguosha:runtime frame
