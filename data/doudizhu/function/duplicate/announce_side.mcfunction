function doudizhu:duplicate/format_side
# 原中文：["本桌已结束，","。等待另一桌完成。"]
tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.duplicate.announce_side.text_001","fallback":"本桌已结束，",color:"yellow"},{nbt:"side_text",storage:"doudizhu:ui",interpret:true},{"translate":"fimel_card.game.10.doudizhu.duplicate.announce_side.text_002","fallback":"。等待另一桌完成。",color:"yellow"}]
