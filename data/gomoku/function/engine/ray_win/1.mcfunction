$execute if score #$(key) gm_ctx matches 1.. unless data entity @s data.gomoku{win:[$(s0)]} run data modify entity @s data.gomoku.win append value $(s0)
