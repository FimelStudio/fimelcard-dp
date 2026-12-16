data modify storage sanguosha:runtime frame.ddz_judge set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.chosen_option.id
data modify storage sanguosha:runtime frame merge value {skill:"ddz_feiyang",selected:[],targets:[],target_objects:[],spec:{min_cards:2,max_cards:2,equipment:0,min_targets:0,max_targets:0,target:"other"}}
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["飞扬：选择两张手牌弃置，并移除刚才选择的一张判定牌；取消不扣牌。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"skill_select","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ddz.feiyang_cost.text_001","fallback":"飞扬：选择两张手牌弃置，并移除刚才选择的一张判定牌；取消不扣牌。","color":"yellow"},"accept":"sanguosha:skill/apply_ddz_feiyang","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
execute as @a[tag=sgs.operator,limit=1] run function sanguosha:ui/open
