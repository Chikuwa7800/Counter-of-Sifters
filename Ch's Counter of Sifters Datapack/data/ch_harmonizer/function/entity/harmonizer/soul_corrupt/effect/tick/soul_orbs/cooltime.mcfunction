#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/cooltime
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harm.bullet.ammo 1
execute if score @s ch_harm.bullet.ammo matches 100 run playsound ch_harmonizer:entity.harmonizer.soul_corrupted.soul_orbs.charge hostile @a ~ ~ ~ 2 1
execute if score @s ch_harm.bullet.ammo matches 100..160 run particle end_rod ~ ~1 ~ 0.0 0.0 0.0 0.05 1
$execute if score @s ch_harm.bullet.ammo matches 160 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] eyes rotated ~-45 ~-20 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/summon_orbs with entity @s data
$execute if score @s ch_harm.bullet.ammo matches 165 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] eyes rotated ~45 ~-20 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/summon_orbs with entity @s data
$execute if score @s ch_harm.bullet.ammo matches 170 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] eyes rotated ~0 ~-20 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/summon_orbs with entity @s data
execute if score @s ch_harm.bullet.ammo matches 171.. run scoreboard players reset @s ch_harm.bullet.ammo