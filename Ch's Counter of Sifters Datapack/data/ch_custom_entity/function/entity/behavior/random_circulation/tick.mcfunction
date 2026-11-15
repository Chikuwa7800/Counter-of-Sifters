#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:entity/behavior/random_circulation/tick
#||
#|| ------ End ------ ||#
## ランダム循環
 scoreboard players add @s ch_custom_entity.behavior.count 1
 $execute if score @s ch_custom_entity.behavior.count matches $(circulation_count) run return run function ch_custom_entity:entity/behavior/random_circulation/special with entity @s data
 $execute if score @s ch_custom_entity.behavior.count matches ..$(circulation_count) run function ch_custom_entity:entity/behavior/random_circulation/normal with entity @s data
