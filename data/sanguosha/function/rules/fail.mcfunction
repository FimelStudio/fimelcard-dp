scoreboard players set #legal sgs_ctx 0
$execute as @a[tag=sgs.operator,limit=1] run function sanguosha:feedback/notice {text:$(text)}
return 0
