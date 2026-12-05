execute if score #from sgs_ctx < #to sgs_ctx if score @s sgs_order > #from sgs_ctx if score @s sgs_order <= #to sgs_ctx run scoreboard players add #distance sgs_ctx 1
execute if score #from sgs_ctx > #to sgs_ctx if score @s sgs_order > #from sgs_ctx run scoreboard players add #distance sgs_ctx 1
execute if score #from sgs_ctx > #to sgs_ctx if score @s sgs_order <= #to sgs_ctx run scoreboard players add #distance sgs_ctx 1
