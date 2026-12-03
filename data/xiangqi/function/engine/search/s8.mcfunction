scoreboard players set #from xq_ctx 8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches 1 run function xiangqi:engine/search/side1/p1/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches 2 run function xiangqi:engine/search/common/p2/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches 3 run function xiangqi:engine/search/common/p3/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches 4 run function xiangqi:engine/search/common/p4/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches 5 run function xiangqi:engine/search/common/p5/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches 6 run function xiangqi:engine/search/side1/p6/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches 7 run function xiangqi:engine/search/common/p7/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches -1 run function xiangqi:engine/search/side-1/p1/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches -2 run function xiangqi:engine/search/common/p2/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches -3 run function xiangqi:engine/search/common/p3/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches -4 run function xiangqi:engine/search/common/p4/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches -5 run function xiangqi:engine/search/common/p5/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches -6 run function xiangqi:engine/search/side-1/p6/s8
execute if score #found xq_ctx matches 0 if score #b8 xq_ctx matches -7 run function xiangqi:engine/search/common/p7/s8
