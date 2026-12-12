data modify storage sanguosha:ui reward_event set value {event:{fn:"sanguosha:ddz/gongku",actor:0}}
execute store result storage sanguosha:ui reward_event.event.actor int 1 run scoreboard players get @s sgs_seat
function sanguosha:queue/push with storage sanguosha:ui reward_event
