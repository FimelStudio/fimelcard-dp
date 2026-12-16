scoreboard players set #run gm_ctx 1
$execute if score #run gm_ctx matches 1 if score #b$(s0) gm_ctx = #stone gm_ctx run scoreboard players add #length gm_ctx 1
$execute if score #run gm_ctx matches 1 if score #b$(s0) gm_ctx matches 0 run scoreboard players add #open gm_ctx 1
$execute unless score #b$(s0) gm_ctx = #stone gm_ctx run scoreboard players set #run gm_ctx 0
$execute if score #run gm_ctx matches 1 if score #b$(s1) gm_ctx = #stone gm_ctx run scoreboard players add #length gm_ctx 1
$execute if score #run gm_ctx matches 1 if score #b$(s1) gm_ctx matches 0 run scoreboard players add #open gm_ctx 1
$execute unless score #b$(s1) gm_ctx = #stone gm_ctx run scoreboard players set #run gm_ctx 0
$execute if score #run gm_ctx matches 1 if score #b$(s2) gm_ctx = #stone gm_ctx run scoreboard players add #length gm_ctx 1
$execute if score #run gm_ctx matches 1 if score #b$(s2) gm_ctx matches 0 run scoreboard players add #open gm_ctx 1
$execute unless score #b$(s2) gm_ctx = #stone gm_ctx run scoreboard players set #run gm_ctx 0
$execute if score #run gm_ctx matches 1 if score #b$(s3) gm_ctx = #stone gm_ctx run scoreboard players add #length gm_ctx 1
$execute if score #run gm_ctx matches 1 if score #b$(s3) gm_ctx matches 0 run scoreboard players add #open gm_ctx 1
$execute unless score #b$(s3) gm_ctx = #stone gm_ctx run scoreboard players set #run gm_ctx 0
