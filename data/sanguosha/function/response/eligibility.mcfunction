function sanguosha:ext/hongyan_response
data modify storage sanguosha:runtime response.effective_kind set from storage sanguosha:runtime response.kind
execute if data storage sanguosha:runtime frame{prompt_kind:"nullification"} if data storage sanguosha:runtime response{key:"nullification"} run scoreboard players set #eligible sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"jink"} run function sanguosha:response/can_jink
execute if data storage sanguosha:runtime frame{prompt_kind:"slash"} run function sanguosha:response/can_slash
execute if data storage sanguosha:runtime frame{prompt_kind:"duel"} run function sanguosha:response/can_slash
execute if data storage sanguosha:runtime frame{prompt_kind:"collateral_slash"} run function sanguosha:response/can_slash
execute if data storage sanguosha:runtime frame{prompt_kind:"blade_slash"} run function sanguosha:response/can_slash
execute if data storage sanguosha:runtime frame{prompt_kind:"double_sword"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"rescue"} run function sanguosha:response/can_rescue
execute if data storage sanguosha:runtime frame{prompt_kind:"guicai"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"fire_show"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"fire_cost"} run function sanguosha:fire/check_suit with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{prompt_kind:"pindian"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"pindian"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"guidao"} if data storage sanguosha:runtime response{red:0} run scoreboard players set #eligible sgs_ctx 1
