execute if entity @s[tag=dc.prompt_informed] run return 0
tag @s add dc.prompt_informed
tellraw @s {"translate":"fimel_card.game.06.decrypto.prompt.give_tool.text_001","fallback":"[谍报风云] 按%1$s丢出紫色染料，查看密码和己方词条，填写三条提示。每条最多24个字符；提交需要OP权限。关闭不保存草稿。","with":[{"keybind":"key.drop"}],color:'yellow'}
