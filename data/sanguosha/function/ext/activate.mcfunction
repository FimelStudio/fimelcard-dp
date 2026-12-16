# 原中文：["此主公技由其他同势力角色在其出牌阶段发起。"]
execute if data storage sanguosha:runtime frame{skill:"huangtian"} if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"huangtian"}] run return run execute as @a[tag=sgs.operator,limit=1] run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.ext.activate.text_001","fallback":"此主公技由其他同势力角色在其出牌阶段发起。","color":"red"}}
# 原中文：["此主公技由其他同势力角色在其出牌阶段发起。"]
execute if data storage sanguosha:runtime frame{skill:"zhiba"} if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"zhiba"}] run return run execute as @a[tag=sgs.operator,limit=1] run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.ext.activate.text_001","fallback":"此主公技由其他同势力角色在其出牌阶段发起。","color":"red"}}
# 原中文：["乱武每局只能发动一次。"]
execute if data storage sanguosha:runtime frame{skill:"luanwu"} if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{luanwu:1b} run return run execute as @a[tag=sgs.operator,limit=1] run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.ext.activate.text_002","fallback":"乱武每局只能发动一次。","color":"red"}}
execute if data storage sanguosha:runtime frame{skill:"luanwu"} run return run function sanguosha:skill/luanwu
# 原中文：["本回合尚未发动双雄并完成判定。"]
execute if data storage sanguosha:runtime frame{skill:"shuangxiong"} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.shuangxiong run return run execute as @a[tag=sgs.operator,limit=1] run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.ext.activate.text_003","fallback":"本回合尚未发动双雄并完成判定。","color":"red"}}
execute if data storage sanguosha:runtime frame{skill:"shuangxiong"} run data modify storage sanguosha:runtime frame.skill set value "shuangxiong_cast"
function sanguosha:skill/select with storage sanguosha:runtime frame
