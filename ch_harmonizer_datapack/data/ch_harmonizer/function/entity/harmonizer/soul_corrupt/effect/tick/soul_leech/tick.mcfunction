#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_leech/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_leech/particle with entity @s data

scoreboard players add @s ch_harm.bullet.ch_harm.bullet.damage 1
$execute if score @s ch_harm.bullet.ch_harm.bullet.damage matches 20 run damage @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] 1 ch_harmonizer:soul_corrupt/soul_leech by @n[tag=ch_sentinels.collision,scores={ch_harm_eii.entity_id=$(id)}]
execute if score @s ch_harm.bullet.ch_harm.bullet.damage matches 20 run scoreboard players add @s ch_custom_entity.health.now 4
$execute if score @s ch_harm.bullet.ch_harm.bullet.damage matches 20 at @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] run playsound ch_harmonizer:entity.harmonizer.soul_corrupted.soul_leech hostile @a ~ ~ ~ 1 1
execute if score @s ch_harm.bullet.ch_harm.bullet.damage matches 20.. run scoreboard players reset @s ch_harm.bullet.ch_harm.bullet.damage
