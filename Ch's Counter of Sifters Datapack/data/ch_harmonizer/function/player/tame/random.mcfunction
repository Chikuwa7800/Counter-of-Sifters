#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player/tame/random
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
$execute if entity @p[scores={ch_harm_eii.entity_id=$(owner)},tag=ch_harmonizer.player.attacked_to_harmonizer] run return fail
execute store result score @s ch_harmonizer.player.tame_ratio run random value 1..100
$execute if score @s ch_harmonizer.player.tame_ratio matches 6..100 positioned ~1 ~ ~1 run function ch_harmonizer:player/tame/failed/main {"owner":$(owner)}
$execute if score @s ch_harmonizer.player.tame_ratio matches 1..5 positioned ~1 ~ ~1 run function ch_harmonizer:player/tame/success/main  {"owner":$(owner)}
kill @n[type=item,tag=ch_harmonizer.defined_echo_shard,tag=ch_harmonizer.defined_echo_shard.has_thrower]