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
execute if data storage sanguosha:runtime frame{skill:"qiangxi"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"强袭：选一名攻击范围内的其他角色；不选牌则失去1点体力，或选择一张武器弃置。弃武器后按剩余范围判断。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"tianyi"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"天义：选择有手牌的其他角色拼点；双方各自选一张手牌，点数大者赢，平局算你没赢。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"quhu"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"驱虎：选择体力值大于你且有手牌的其他角色拼点。获胜后再选其攻击范围内受伤害的角色。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"quhu_target"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"驱虎：选择被驱使角色攻击范围内的另一名角色，受到其造成的1点伤害；可以选择你自己。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"luanji"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"乱击：选择两张相同花色的手牌，当万箭齐发使用，会同时影响队友。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"tianxiang"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"天香：选一张红桃手牌和一名其他角色，将本次伤害转移给他。你的黑桃手牌受红颜影响视为红桃。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"leiji"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"雷击：选择一名角色进行判定，黑桃结果令其受到你造成的2点雷电伤害。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"jieming"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"节命：选择一名存活角色，将其手牌补至体力上限，至多5张。可选择自己。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"fangzhu"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"放逐：选择一名其他角色，令其摸等于你已损失体力值的牌，然后翻面。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"yinghun"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"英魂：先选择一名其他角色，随后选择“摸X弃一”或“摸一弃X”。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"yinghun_discard"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"英魂：选择一张手牌或装备弃置；放弃时由服务端自动补足弃牌。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"yinghun_discard_many"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"英魂：选择需要弃置的手牌或装备；没有足够的牌时须全部弃置，放弃时自动补足。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"shensu_first"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"神速①：选择一名其他合法角色，跳过本回合判定与摸牌，视为对其使用一张无距离限制的杀。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"shensu_second"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"神速②：选择一张手牌或装备区的装备牌和另一名合法角色，弃牌并跳过出牌阶段，视为使用杀。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"tiaoxin"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"挑衅：选一名攻击范围内包含你的其他角色；其需对你使用杀，否则你弃置其一张手牌或装备。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"huangtian"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"黄天：选择一张闪或闪电手牌，交给群势力主公张角；本出牌阶段限一次。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"zhiba"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"制霸：选择吴势力主公孙策拼点。你没赢时，他可获得两张拼点牌；本出牌阶段限一次。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"duanliang"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"断粮：选择一张黑色基本牌或装备牌，当兵粮寸断使用，选择距离不大于2的其他合法角色。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"lianhuan"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"连环：选择一张梅花手牌和至多两名角色；不选目标则重铸摸一张。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"shuangxiong_cast"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"双雄：选择与本回合双雄判定牌颜色不同的一张手牌，以及决斗目标。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"tianyi_attack"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"天义：为这张杀选择一至两名合法目标。获胜效果使本回合可用两张杀，且杀无距离限制。","color":"aqua"}
execute if data storage sanguosha:runtime frame{skill:"luanwu_target"} run data modify storage sanguosha:runtime prompt.prompt_text set value {"text":"乱武：选择距离最近且可成为杀目标的另一名角色，随后须对其使用杀，否则失去1点体力。可以放弃并失去体力。","color":"aqua"}
function sanguosha:prompt/open
