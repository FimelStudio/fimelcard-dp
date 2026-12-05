$data modify storage sanguosha:runtime hook set value {event:{fn:"sanguosha:skill/offer",skill:"$(skill)",actor:0}}
execute store result storage sanguosha:runtime hook.event.actor int 1 run scoreboard players get @s sgs_seat
function sanguosha:queue/push with storage sanguosha:runtime hook
