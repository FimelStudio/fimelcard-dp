function doudizhu:action/context
execute if entity @e[tag=dd.current,scores={dd_state=5},limit=1] run function doudizhu:double/open
function doudizhu:action/clear_context
