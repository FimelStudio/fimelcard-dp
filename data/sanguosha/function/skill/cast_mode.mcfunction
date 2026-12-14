scoreboard players operation #caster_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat
$execute as @a[tag=sgs.audience] if score @s sgs_seat = #caster_seat sgs_ctx run scoreboard players set @s sgs_cast $(kind)
# 原中文：["已启用本次技能转换；选择符合条件的牌并指定目标后出牌。成功使用一次后自动取消，下次转换需重新点击技能，也可在手牌窗口取消。"]
execute as @a[tag=sgs.operator,limit=1] run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.skill.cast_mode.text_001","fallback":"已启用本次技能转换；选择符合条件的牌并指定目标后出牌。成功使用一次后自动取消，下次转换需重新点击技能，也可在手牌窗口取消。","color":"light_purple"}}
function sanguosha:system/dirty
