# fimel:shared-v1
$execute if score @e[tag=go.board,scores={go_sq=$(a)},limit=1] go_piece = @s go_turn run scoreboard players add #ai_own go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(a)},limit=1] go_piece matches 0 run scoreboard players add #ai_empty go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(a)},limit=1] go_piece matches -1..1 unless score @e[tag=go.board,scores={go_sq=$(a)},limit=1] go_piece matches 0 unless score @e[tag=go.board,scores={go_sq=$(a)},limit=1] go_piece = @s go_turn run scoreboard players add #ai_opp go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(b)},limit=1] go_piece = @s go_turn run scoreboard players add #ai_own go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(b)},limit=1] go_piece matches 0 run scoreboard players add #ai_empty go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(b)},limit=1] go_piece matches -1..1 unless score @e[tag=go.board,scores={go_sq=$(b)},limit=1] go_piece matches 0 unless score @e[tag=go.board,scores={go_sq=$(b)},limit=1] go_piece = @s go_turn run scoreboard players add #ai_opp go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(c)},limit=1] go_piece = @s go_turn run scoreboard players add #ai_own go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(c)},limit=1] go_piece matches 0 run scoreboard players add #ai_empty go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(c)},limit=1] go_piece matches -1..1 unless score @e[tag=go.board,scores={go_sq=$(c)},limit=1] go_piece matches 0 unless score @e[tag=go.board,scores={go_sq=$(c)},limit=1] go_piece = @s go_turn run scoreboard players add #ai_opp go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(d)},limit=1] go_piece = @s go_turn run scoreboard players add #ai_own go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(d)},limit=1] go_piece matches 0 run scoreboard players add #ai_empty go_ctx 1
$execute if score @e[tag=go.board,scores={go_sq=$(d)},limit=1] go_piece matches -1..1 unless score @e[tag=go.board,scores={go_sq=$(d)},limit=1] go_piece matches 0 unless score @e[tag=go.board,scores={go_sq=$(d)},limit=1] go_piece = @s go_turn run scoreboard players add #ai_opp go_ctx 1
