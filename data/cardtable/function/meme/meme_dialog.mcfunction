scoreboard players enable @s ct_meme
scoreboard players set @s ct_ui_close 0
scoreboard players enable @s ct_ui_close
# 原中文：["发送表情包 / 语音","表情包","语音","关闭"]
dialog show @s {"type":"minecraft:multi_action","title":{"translate":"fimel_card.common.cardtable.meme.meme_dialog.text_001","fallback":"发送表情包 / 语音","color":"white","bold":true},"columns":2,"actions":[{"label":{"translate":"fimel_card.common.cardtable.meme.meme_dialog.text_002","fallback":"表情包"},"action":{"type":"minecraft:run_command","command":"trigger ct_meme set 201"}},{"label":{"translate":"fimel_card.common.cardtable.meme.meme_dialog.text_003","fallback":"语音"},"action":{"type":"minecraft:run_command","command":"trigger ct_meme set 202"}}],"exit_action":{"label":{"translate":"fimel_card.common.cardtable.meme.meme_dialog.label_001","fallback":"关闭"},action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}},"pause":false,after_action:"none"}
