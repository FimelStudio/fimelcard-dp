function skull:player/audience
function skull:player/controls
scoreboard players operation #turn sk_ctx = @s sk_turn
scoreboard players operation #lead sk_ctx = @s sk_lead
execute if score @s sk_state matches 2..3 as @a[tag=sk.audience] if score @s sk_seat = #turn sk_ctx run function skull:hand/sync
execute if score @s sk_state matches 2..3 as @a[tag=sk.audience] if score @s sk_seat = #turn sk_ctx run tellraw @s {"translate":"fimel_card.game.09.skull.controls.bid_hint","fallback":"轮到你：可以扣牌时选中手牌按%1$s；紫色染料按%1$s叫花。","color":"yellow","with":[{"keybind":"key.drop"}]}
execute if score @s sk_state matches 5 as @a[tag=sk.audience] if score @s sk_seat = #lead sk_ctx run function skull:hand/sync
execute if score @s sk_state matches 5 as @a[tag=sk.audience] if score @s sk_seat = #lead sk_ctx run tellraw @s {"translate":"fimel_card.game.09.skull.controls.discard","fallback":"[仅你可见] 翻到了自己的骷髅。选中要永久弃掉的牌，按%1$s确认；包括本轮已扣下的牌。","color":"red","with":[{"keybind":"key.drop"}]}
