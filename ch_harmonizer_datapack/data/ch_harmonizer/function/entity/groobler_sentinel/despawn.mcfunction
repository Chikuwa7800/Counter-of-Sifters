#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/despawn
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
execute if entity @a[distance=..32] run scoreboard players reset @s ch_harmonizer.despawn
execute unless entity @a[distance=..32] run scoreboard players add @s ch_harmonizer.despawn 1

execute unless entity @a[distance=..32] if score @s ch_harmonizer.despawn matches 600.. store result score @s ch_harmonizer.despawn.random run random value 1..800
execute unless entity @a[distance=..32] if score @s ch_harmonizer.despawn matches 600.. if score @s ch_harmonizer.despawn.random matches 1 on vehicle run kill @s
execute unless entity @a[distance=..32] if score @s ch_harmonizer.despawn matches 600.. if score @s ch_harmonizer.despawn.random matches 1 run function z_ch_harmonizer_model:groobler_sentinel/remove/this