#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/scratch/damage
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/scratch/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # ダメージ処理
  $execute rotated as @s positioned ^1 ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  $execute rotated as @s positioned ^ ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  $execute rotated as @s positioned ^-1 ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]

  $execute rotated as @s positioned ~ ~1 ~ positioned ^1 ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  $execute rotated as @s positioned ~ ~1 ~ positioned ^ ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  $execute rotated as @s positioned ~ ~1 ~ positioned ^-1 ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]

  $execute rotated as @s positioned ~ ~-1 ~ positioned ^1 ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  $execute rotated as @s positioned ~ ~-1 ~ positioned ^ ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  $execute rotated as @s positioned ~ ~-1 ~ positioned ^-1 ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 10 ch_harmonizer:swipe by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  