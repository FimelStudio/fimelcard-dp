# 原中文：["手速制：前2秒×4，超过2秒至5秒×2，超过5秒至15秒×1；超时无人叫则重新发牌。"]
data modify storage doudizhu:ui status set value {"translate":"fimel_card.game.10.doudizhu.dialog.speed_buttons.text_001","fallback":"手速制：前2秒×4，超过2秒至5秒×2，超过5秒至15秒×1；超时无人叫则重新发牌。",color:"gold"}
# 原中文：["叫地主"]
data modify storage doudizhu:ui controls append value {"label":{"translate":"fimel_card.game.10.doudizhu.dialog.speed_buttons.text_002","fallback":"叫地主"},"width":160,"action":{"type":"minecraft:run_command","command":"trigger dd_action set 207"}}
