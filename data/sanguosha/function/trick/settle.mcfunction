function sanguosha:queue/context with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame.counter_name run function sanguosha:feedback/trick_result
$execute if predicate {type:"minecraft:int_value_check",value:$(cancelled),test:1} run return run function $(on_cancel) with storage sanguosha:runtime frame
$function $(effect) with storage sanguosha:runtime frame
