#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/apply/health
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select_all
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.root.condition.soul_corrupted.Health
data modify entity @s data."soul_enchant" set value "Health"
execute store result score @s ch_harmonizer.poise run compute entity @s integer {"type":"mul",inputs:[{"type":"score",score:"ch_harmonizer.poise",target:"this"},2]}
$execute store result score @s ch_custom_entity.health.max run compute entity @s float {"type":"mul",inputs:[1.6,$(max_health)]}
$execute store result score @s ch_custom_entity.health.now run compute entity @s float {"type":"mul",inputs:[1.6,$(first_health)]}
$execute store result entity @s data."max_health" float 1 run compute entity @s float {"type":"mul",inputs:[1.6,$(max_health)]}
$execute store result entity @s data."first_health" float 1 run compute entity @s float {"type":"mul",inputs:[1.6,$(first_health)]}
data modify entity @s data."soul_enchant_value" set value "5"
return 1