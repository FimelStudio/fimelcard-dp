function sanguosha:queue/context with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame.counter_name run function sanguosha:feedback/trick_result
$execute if predicate {condition:"minecraft:value_check",value:$(cancelled),range:1} run return run function $(on_cancel) with storage sanguosha:runtime frame
$function $(effect) with storage sanguosha:runtime frame
