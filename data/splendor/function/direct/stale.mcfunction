function splendor:direct/reset
execute as @e[tag=sp.current,limit=1] at @s run function splendor:visual/selection
# 原中文：["局面已更新，请重新选择。"]
function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.stale.text_001","fallback":"局面已更新，请重新选择。","color":"yellow"}}
