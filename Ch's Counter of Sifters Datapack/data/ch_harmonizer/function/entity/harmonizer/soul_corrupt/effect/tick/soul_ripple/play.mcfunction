#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/cooltime
#||
#|| ------ End ------ ||#
playsound ch_harmonizer:entity.harmonizer.soul_corrupted.soul_ripple hostile @a ~ ~ ~ 2 1
$summon item_display ~ ~0.25 ~ {Tags:["ch_harmonizer.complex_particle","ch_harmonizer.complex_particle.soul_ripple"],teleport_duration:1,data:{"id":$(id)}}
$execute as @n[tag=ch_harmonizer.complex_particle.soul_ripple] facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
$execute as @n[tag=ch_harmonizer.complex_particle.soul_ripple] facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet rotated ~ 0 positioned ~ ~0.25 ~ run tp @s ^ ^ ^-3
scoreboard players reset @s ch_harmonizer.experience_orb