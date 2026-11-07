#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:tamed_mobs
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
execute if entity @s[type=!fox,type=!ocelot] store success score @s ch_harmonizer.entity.is_tamed run data get entity @s Owner
execute if entity @s[type=fox] store success score @s ch_harmonizer.entity.is_tamed run data get entity @s Trusted
execute if entity @s[type=ocelot] store success score @s ch_harmonizer.entity.is_tamed run data get entity @s Trusting
tag @s[scores={ch_harmonizer.entity.is_tamed=1}] add ch_harmonizer.is_tamed
