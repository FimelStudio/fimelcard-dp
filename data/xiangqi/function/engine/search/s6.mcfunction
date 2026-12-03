scoreboard players set #from xq_ctx 6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches 1 run function xiangqi:engine/search/side1/p1/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches 2 run function xiangqi:engine/search/common/p2/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches 3 run function xiangqi:engine/search/common/p3/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches 4 run function xiangqi:engine/search/common/p4/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches 5 run function xiangqi:engine/search/common/p5/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches 6 run function xiangqi:engine/search/side1/p6/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches 7 run function xiangqi:engine/search/common/p7/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches -1 run function xiangqi:engine/search/side-1/p1/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches -2 run function xiangqi:engine/search/common/p2/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches -3 run function xiangqi:engine/search/common/p3/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches -4 run function xiangqi:engine/search/common/p4/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches -5 run function xiangqi:engine/search/common/p5/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches -6 run function xiangqi:engine/search/side-1/p6/s6
execute if score #found xq_ctx matches 0 if score #b6 xq_ctx matches -7 run function xiangqi:engine/search/common/p7/s6
