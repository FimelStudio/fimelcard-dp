data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["飞扬：先点击要弃置的判定牌，再选择两张手牌作为费用。确认前不扣牌。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"ddz_feiyang_judge","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ddz.feiyang_choose.text_001","fallback":"飞扬：先点击要弃置的判定牌，再选择两张手牌作为费用。确认前不扣牌。","color":"yellow"},"accept":"sanguosha:ddz/feiyang_cost","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
execute as @a[tag=sgs.operator,limit=1] run function sanguosha:ui/open
