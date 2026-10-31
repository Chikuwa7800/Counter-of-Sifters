#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/scratch/damage
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/scratch/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # ダメージ処理
  $execute rotated as @s rotated ~ 0 positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=0] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^-2 run damage @s 3 mob_attack by @n[tag=ch_custom_entity.collision,scores={eii.entity_id=$(id)}]