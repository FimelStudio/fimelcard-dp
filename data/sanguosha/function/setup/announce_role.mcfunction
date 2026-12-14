scoreboard players operation #role_seat sgs_ctx = @s sgs_seat
# 原中文：["[三国杀] 你的身份：主公。保护自己，与忠臣一起消灭反贼和内奸。你先选择武将。"]
execute if score @s sgs_role matches 1 as @a[tag=sgs.audience] if score @s sgs_seat = #role_seat sgs_ctx run tellraw @s {"translate":"fimel_card.game.24.sanguosha.setup.announce_role.text_001","fallback":"[三国杀] 你的身份：主公。保护自己，与忠臣一起消灭反贼和内奸。你先选择武将。","color":"gold"}
# 原中文：["[三国杀] 你的身份：忠臣。保护主公，消灭反贼和内奸；你的身份暂不公开。"]
execute if score @s sgs_role matches 2 as @a[tag=sgs.audience] if score @s sgs_seat = #role_seat sgs_ctx run tellraw @s {"translate":"fimel_card.game.24.sanguosha.setup.announce_role.text_002","fallback":"[三国杀] 你的身份：忠臣。保护主公，消灭反贼和内奸；你的身份暂不公开。","color":"yellow"}
# 原中文：["[三国杀] 你的身份：反贼。消灭主公；你的身份暂不公开。"]
execute if score @s sgs_role matches 3 as @a[tag=sgs.audience] if score @s sgs_seat = #role_seat sgs_ctx run tellraw @s {"translate":"fimel_card.game.24.sanguosha.setup.announce_role.text_003","fallback":"[三国杀] 你的身份：反贼。消灭主公；你的身份暂不公开。","color":"red"}
# 原中文：["[三国杀] 你的身份：内奸。成为唯一存活者；你的身份暂不公开。"]
execute if score @s sgs_role matches 4 as @a[tag=sgs.audience] if score @s sgs_seat = #role_seat sgs_ctx run tellraw @s {"translate":"fimel_card.game.24.sanguosha.setup.announce_role.text_004","fallback":"[三国杀] 你的身份：内奸。成为唯一存活者；你的身份暂不公开。","color":"light_purple"}
