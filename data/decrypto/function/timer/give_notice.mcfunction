clear @s minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'timeout'}}]
# 原中文：["第 $(round) 回合加密超时（按Q查看）"]
$give @s minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.06.decrypto.items.text_007","fallback":"第 %1$s 回合加密超时（按%2$s查看）","with":[{"translate":"$(round)","fallback":"$(round)"},{"keybind":"key.drop"}],color:"red"},minecraft:custom_data={decrypto:{tool:'timeout',round:$(round),table:$(table),token:$(token)}},minecraft:max_stack_size=1]
