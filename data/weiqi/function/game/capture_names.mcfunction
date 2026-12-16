# 原中文：["基础人机"]
data modify entity @s data.weiqi.black_name set value {"translate":"fimel_card.game.20.weiqi.game.capture_names.text_001","fallback":"基础人机",color:"aqua"}
# 原中文：["基础人机"]
data modify entity @s data.weiqi.white_name set value {"translate":"fimel_card.game.20.weiqi.game.capture_names.text_001","fallback":"基础人机",color:"aqua"}
execute as @a[tag=go.audience] run function weiqi:player/capture_name
