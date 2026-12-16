function decrypto:player/audience
# 原中文：["[谍报风云] 你属于红队。"]
execute if score @s dc_mode matches 4 as @a[tag=dc.audience,scores={dc_team=1}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_001","fallback":"[谍报风云] 你属于红队。",color:"red"}
# 原中文：["[谍报风云] 你属于合作队。"]
execute if score @s dc_mode matches 3 as @a[tag=dc.audience,scores={dc_team=1}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_002","fallback":"[谍报风云] 你属于合作队。",color:"green"}
# 原中文：["[谍报风云] 你属于蓝队。"]
execute if score @s dc_mode matches 4 as @a[tag=dc.audience,scores={dc_team=2}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_003","fallback":"[谍报风云] 你属于蓝队。",color:"blue"}
# 原中文：["[谍报风云] 你是独立截密者。"]
execute if score @s dc_mode matches 3 as @a[tag=dc.audience,scores={dc_team=2}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_004","fallback":"[谍报风云] 你是独立截密者。",color:"red"}
# 原中文：["本轮轮空，无需提交提示或密码。"]
execute as @a[tag=dc.audience,scores={dc_role=0}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_005","fallback":"本轮轮空，无需提交提示或密码。",color:"yellow"}
# 原中文：["本轮身份：加密者。"]
execute as @a[tag=dc.audience,scores={dc_role=1}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_006","fallback":"本轮身份：加密者。",color:"yellow"}
# 原中文：["双方提示公开后，你还负责拦截。"]
execute if score @s dc_mode matches 4 if score @s dc_round matches 2.. as @a[tag=dc.audience,scores={dc_role=1,dc_size=2}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_007","fallback":"双方提示公开后，你还负责拦截。",color:"yellow"}
# 原中文：["本轮身份：解密者。"]
execute as @a[tag=dc.audience,scores={dc_role=2}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_008","fallback":"本轮身份：解密者。",color:"yellow"}
# 原中文：["本轮身份：拦截者。"]
execute as @a[tag=dc.audience,scores={dc_role=3}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_009","fallback":"本轮身份：拦截者。",color:"yellow"}
# 原中文：["本轮身份：解密者。"]
execute as @a[tag=dc.audience,scores={dc_role=4}] run tellraw @s {"translate":"fimel_card.game.06.decrypto.player.announce_roles.text_008","fallback":"本轮身份：解密者。",color:"yellow"}
