execute unless score @s sk_state matches 2..3 run return 0
execute unless score @s sk_turn = #view_seat sk_ctx run return 0
execute unless entity @a[tag=sk.viewer,scores={sk_pass=0},limit=1] run return 0
data modify storage skull:ui dialog set value {"type":"minecraft:multi_action","title":{"translate":"fimel_card.game.09.skull.controls.title","fallback":"叫几张花"},"body":[],"actions":[],"columns":4,"exit_action":{"label":{"text":"×"},"action":{"type":"minecraft:run_command","command":"trigger ct_ui_close set 1"}},"pause":false,"after_action":"none"}
scoreboard players operation #base sk_ctx = @s sk_epoch
scoreboard players operation #base sk_ctx *= #hundred sk_ctx
function skull:ui/bids
execute as @a[tag=sk.viewer,limit=1] run function skull:ui/show with storage skull:ui
