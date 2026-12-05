data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
$data modify storage sanguosha:runtime prompt.spec set from storage sanguosha:catalog skill_specs.$(skill)
data modify storage sanguosha:runtime prompt.prompt_kind set value "skill_select"
data modify storage sanguosha:runtime prompt.selected set value []
data modify storage sanguosha:runtime prompt.targets set value []
data modify storage sanguosha:runtime prompt.target_objects set value []
data modify storage sanguosha:runtime prompt.accept set value "sanguosha:skill/submit"
data modify storage sanguosha:runtime prompt.reject set value "sanguosha:skill/cancel"
data modify storage sanguosha:runtime prompt.prompt_text set value {text:"选择技能需要的牌和目标后确认。",color:"light_purple"}
execute if data storage sanguosha:runtime frame{skill:"rende"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"仁德：选择要赠送的手牌和一名其他角色。可多次赠送，累计满两张仅回复一次体力。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"zhiheng"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"制衡：选择任意数量的手牌／装备，弃置后摸相同数量；本阶段限一次。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"fanjian"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"反间：选择一名其他角色；由其猜花色后获得你的一张随机手牌。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"jieyin"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"结姻：选择两张手牌和一名受伤的其他男性角色，你们各回复1点体力。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"qingnang"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"青囊：选择一张手牌和一名受伤角色（可以是自己），弃牌并令其回复1点体力。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"lijian"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"离间：选择一张手牌／装备和两名其他男性角色，令两者决斗；第二名先响应杀。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"tuxi"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"突袭：选择一至两名有手牌的其他角色，再分别点击一张手牌牌背获得；放弃则正常摸两张。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"ganglie_cost"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"刚烈：选择并弃置两张手牌；或点击放弃，受到夏侯惇造成的1点普通伤害。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"yiji"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"遗计：只可分配本次摸到的两张牌。选择牌和接收者，可分开赠送；放弃则保留剩余牌。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"axe_cost"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"贯石斧：选择两张手牌／装备弃置，此杀仍命中；不能弃置贯石斧本身。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"spear"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"丈八蛇矛：选择两张手牌当杀，并选择攻击范围内的另一名角色。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"spear_response"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"丈八蛇矛：选择两张手牌，当一张杀完成本次响应；确认前不会扣牌。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"liuli"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"流离：选择一张手牌／装备和你弃牌后攻击范围内的其他角色；不能转给出杀者。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"jijiang_target"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"激将：选择你攻击范围内可被杀的另一名角色，再依次询问蜀将是否提供杀。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"halberd"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"方天画戟：选择一至三名合法目标，用最后一张手牌杀攻击这些角色。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"iron_chain"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"铁索连环：选择1～2名角色，或不选目标直接确认重铸摸一张牌。确认前不扣牌。","color":"aqua"}
function sanguosha:prompt/open
