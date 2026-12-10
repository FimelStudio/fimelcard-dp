scoreboard players set #black_trick sgs_ctx 0
execute if data storage sanguosha:runtime frame{red:0} unless data storage sanguosha:runtime frame{card:0} run scoreboard players set #black_trick sgs_ctx 1
execute if data storage sanguosha:runtime frame{red:0} if data storage sanguosha:runtime frame.materials[0] run scoreboard players set #black_trick sgs_ctx 1
