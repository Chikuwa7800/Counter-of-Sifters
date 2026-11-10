#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/bossber_amount
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
$execute store result bossbar ch_harmonizer:harmonizer.$(id) value run scoreboard players get @s ch_custom_entity.health.now
$bossbar set ch_harmonizer:harmonizer.$(id) players @a[distance=..50]
$execute unless entity @s[tag=ch_harmonizer.root.has_owner] run bossbar set ch_harmonizer:harmonizer.$(id) players @a[distance=..50]
$execute if entity @s[tag=ch_harmonizer.root.has_owner] run bossbar set ch_harmonizer:harmonizer.$(id) players @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=..32,predicate=ch_harmonizer:has_echo_shard_in_hotbar]
$execute if entity @s[tag=ch_harmonizer.root.has_owner] run bossbar set ch_harmonizer:harmonizer.$(id) color green
$execute if entity @s[tag=ch_harmonizer.root.has_owner] run team join ch_harmonizer.harmonizer.$(id) @a[scores={ch_harm_eii.entity_id=$(tamed_by)}]