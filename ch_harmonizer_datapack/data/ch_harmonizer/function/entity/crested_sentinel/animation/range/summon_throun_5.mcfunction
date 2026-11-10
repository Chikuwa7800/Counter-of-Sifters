#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_5
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/animation/range/tick
#||
#|| ------ End ------ ||#
$execute rotated as @s rotated ~240 ~ positioned ^ ^ ^0.1 rotated ~ 0 as @n[tag=ch_custom_entity.collision,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harm_bullet_sample:bullet/summon {"damage_type":"ch_harmonizer:crested_projectile","speed":0.5,"damage":0.75,"head_damage":0.75,"gravity":100,"tick":"ch_harmonizer:entity/crested_sentinel/animation/range/throun_tick","hit":"ch_harmonizer:entity/crested_sentinel/animation/range/hit","delete_time":200,"model":"ch_harmonizer:crested_projectile"}
$execute rotated as @s rotated ~240 ~ positioned ^ ^ ^0.1 run data modify entity @n[tag=ch_harm.bullet.normal_bullet,scores={ch_harm.bullet.entity_id=$(bullet_id)}] data."target" set value $(targeting_id)
playsound ch_harmonizer:entity.crested_sentinel.range hostile @a ~ ~ ~ 1 2