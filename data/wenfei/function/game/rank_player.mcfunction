scoreboard players set @s wq_rank 1
scoreboard players operation #score wq_ctx = @s wq_score
scoreboard players set #rank wq_ctx 1
execute as @a[tag=wq.audience] if score @s wq_score > #score wq_ctx run scoreboard players add #rank wq_ctx 1
scoreboard players operation @s wq_rank = #rank wq_ctx
# 原中文：["第 "," 名 · "," 分"]
tellraw @a[tag=wq.audience] [{"translate":"fimel_card.game.08.wenfei.game.rank_player.text_001","fallback":"第 "},{score:{name:"@s",objective:"wq_rank"}},{"translate":"fimel_card.game.08.wenfei.game.rank_player.text_002","fallback":" 名 · "},{selector:"@s"},{text:"："},{score:{name:"@s",objective:"wq_score"}},{"translate":"fimel_card.game.08.wenfei.game.rank_player.text_003","fallback":" 分"}]
