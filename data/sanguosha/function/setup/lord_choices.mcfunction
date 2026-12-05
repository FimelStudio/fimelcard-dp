data modify storage sanguosha:runtime frame.choices set value []
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{key:"caocao"}] run data modify storage sanguosha:runtime frame.choices append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{key:"caocao"}]
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{key:"liubei"}] run data modify storage sanguosha:runtime frame.choices append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{key:"liubei"}]
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{key:"sunquan"}] run data modify storage sanguosha:runtime frame.choices append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{key:"sunquan"}]
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:0}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:1}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:2}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:3}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:4}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:5}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:6}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:7}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:8}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:9}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:10}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:11}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:12}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:13}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:14}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:15}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:16}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:17}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:18}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:19}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:20}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:21}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:22}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:23}
execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {index:24}
