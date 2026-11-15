#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/summon_orbs
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/cooltime
#||
#|| ------ End ------ ||#
playsound ch_harmonizer:entity.harmonizer.soul_corrupted.soul_orbs.shot hostile @a ^ ^ ^1 2 1
$execute positioned ^ ^ ^0.1 as @n[tag=ch_custom_entity.collision,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harm_bullet_sample:bullet/summon {"damage_type":"ch_harmonizer:crested_projectile","speed":0.5,"damage":2,"head_damage":2,"gravity":100,"tick":"ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/tick","hit":"ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/hit","delete_time":200,"model":"air"}
$execute positioned ^ ^ ^0.1 run data modify entity @n[tag=ch_harm.bullet.normal_bullet,scores={ch_harm.bullet.entity_id=$(bullet_id)}] data."target" set value $(targeting_id)
