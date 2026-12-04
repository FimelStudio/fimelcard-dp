execute if entity @e[tag=ca.current,scores={ca_state=3},limit=1] run return run function catan:direct/roll_first
# 原中文：["当前阶段不能建造或交易：请先完成初始布置、弃牌或强盗操作。"]
function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.direct.phase_note.text_001","fallback":"当前阶段不能建造或交易：请先完成初始布置、弃牌或强盗操作。","color":"red"}}
