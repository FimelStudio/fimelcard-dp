# 每次主动打开目录，两项默认全部；筛选刷新直接调用picker/open以保留选项。
scoreboard players set @a[tag=ct.switch_actor,limit=1] ct_pick_kind 0
scoreboard players set @a[tag=ct.switch_actor,limit=1] ct_pick_count 0
function cardtable:menu/picker/open
