function decrypto:player/audience
# 原中文：["════ 本轮公开分工 ════"]
tellraw @a[tag=dc.audience] {"translate":"fimel_card.game.06.decrypto.player.announce_public.text_001","fallback":"════ 本轮公开分工 ════",color:"aqua",bold:true}
# 原中文：["红队"]
execute if score @s dc_mode matches 4 run tellraw @a[tag=dc.audience] {"translate":"fimel_card.game.06.decrypto.player.announce_public.text_002","fallback":"红队",color:"red"}
# 原中文：["合作队"]
execute if score @s dc_mode matches 3 run tellraw @a[tag=dc.audience] {"translate":"fimel_card.game.06.decrypto.player.announce_public.text_003","fallback":"合作队",color:"green"}
# 原中文：["：轮空"]
execute as @a[tag=dc.audience,scores={dc_team=1,dc_role=0}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_004","fallback":"：轮空",color:"gray"}]
# 原中文：["：加密"]
execute as @a[tag=dc.audience,scores={dc_team=1,dc_role=1}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_005","fallback":"：加密",color:"gray"}]
# 原中文：["：解密"]
execute as @a[tag=dc.audience,scores={dc_team=1,dc_role=2}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_006","fallback":"：解密",color:"gray"}]
# 原中文：["：拦截"]
execute as @a[tag=dc.audience,scores={dc_team=1,dc_role=3}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_007","fallback":"：拦截",color:"gray"}]
# 原中文：["：解密"]
execute as @a[tag=dc.audience,scores={dc_team=1,dc_role=4}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_006","fallback":"：解密",color:"gray"}]
# 原中文：["蓝队"]
execute if score @s dc_mode matches 4 run tellraw @a[tag=dc.audience] {"translate":"fimel_card.game.06.decrypto.player.announce_public.text_008","fallback":"蓝队",color:"blue"}
# 原中文：["截密者"]
execute if score @s dc_mode matches 3 run tellraw @a[tag=dc.audience] {"translate":"fimel_card.game.06.decrypto.player.announce_public.text_009","fallback":"截密者",color:"red"}
# 原中文：["：轮空"]
execute as @a[tag=dc.audience,scores={dc_team=2,dc_role=0}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_004","fallback":"：轮空",color:"gray"}]
# 原中文：["：加密"]
execute as @a[tag=dc.audience,scores={dc_team=2,dc_role=1}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_005","fallback":"：加密",color:"gray"}]
# 原中文：["：解密"]
execute as @a[tag=dc.audience,scores={dc_team=2,dc_role=2}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_006","fallback":"：解密",color:"gray"}]
# 原中文：["：拦截"]
execute as @a[tag=dc.audience,scores={dc_team=2,dc_role=3}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_007","fallback":"：拦截",color:"gray"}]
# 原中文：["：解密"]
execute as @a[tag=dc.audience,scores={dc_team=2,dc_role=4}] run tellraw @a[tag=dc.audience] [{selector:"@s",color:"gold"},{"translate":"fimel_card.game.06.decrypto.player.announce_public.text_006","fallback":"：解密",color:"gray"}]
# 原中文：["两人队的加密者也负责拦截。"]
execute if score @s dc_mode matches 4 if score @s dc_round matches 2.. if entity @a[tag=dc.audience,scores={dc_size=2}] run tellraw @a[tag=dc.audience] {"translate":"fimel_card.game.06.decrypto.player.announce_public.text_010","fallback":"两人队的加密者也负责拦截。",color:"yellow"}
