$execute as @a[tag=sgs.audience] if data entity @s {UUID:$(uuid)} run scoreboard players set @s ct_seat $(seat)
$execute as @a[tag=sgs.audience] if data entity @s {UUID:$(uuid)} run scoreboard players set @s sgs_seat $(seat)
$execute as @a[tag=sgs.audience] if data entity @s {UUID:$(uuid)} run scoreboard players set @s sgs_order $(order)
