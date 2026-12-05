execute if score #yiji_left sgs_ctx matches ..0 run return 0
scoreboard players remove #yiji_left sgs_ctx 1
$function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"yiji"}}
function sanguosha:skill/yiji_offer_loop with storage sanguosha:runtime frame
