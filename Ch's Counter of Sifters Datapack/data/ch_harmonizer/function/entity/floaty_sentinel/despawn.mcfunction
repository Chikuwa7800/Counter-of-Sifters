#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/despawn
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/tick
#||
#|| ------ End ------ ||#
execute if entity @a[distance=..30] run scoreboard players reset @s ch_harmonizer.despawn
execute unless entity @a[distance=..30] run scoreboard players add @s ch_harmonizer.despawn 1

execute unless entity @a[distance=..30] if score @s ch_harmonizer.despawn matches 9600.. store result score @s ch_harmonizer.despawn.random run random value 1..800
$execute unless entity @a[distance=..30] if score @s ch_harmonizer.despawn matches 9600.. if score @s ch_harmonizer.despawn.random matches 1 run bossbar remove ch_harmonizer:harmonizer.$(id)
execute unless entity @a[distance=..30] if score @s ch_harmonizer.despawn matches 9600.. if score @s ch_harmonizer.despawn.random matches 1 run function z_ch_harmonizer_model:floaty_sentinel/remove/this
