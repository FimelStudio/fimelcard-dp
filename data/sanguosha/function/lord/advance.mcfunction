$scoreboard players set #help_cursor sgs_ctx $(help_cursor)
scoreboard players add #help_cursor sgs_ctx 1
execute store result storage sanguosha:runtime frame.help_cursor int 1 run scoreboard players get #help_cursor sgs_ctx
data modify storage sanguosha:runtime frame.fn set value "sanguosha:lord/seek"
function sanguosha:queue/copy
