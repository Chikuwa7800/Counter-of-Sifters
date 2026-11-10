#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:echo_shard
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.defined_echo_shard
execute store success score @s ch_harm.bullet.10 run data get entity @s Thrower
execute if score @s ch_harm.bullet.10 matches 0 run return fail
tag @s add ch_harmonizer.defined_echo_shard.has_thrower
execute store result entity @s data."owner" int 1 positioned ~-0.5 ~-0.5 ~-0.5 run scoreboard players get @p[dx=0] ch_harm_eii.entity_id