#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/animation/scratch/damage
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/animation/scratch/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # ダメージ処理
  $execute rotated as @s rotated ~ 0 positioned ^ ^ ^0.25 positioned ~-0.75 ~-0.75 ~-0.75 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=0] unless score @s eii.entity_id matches $(id) positioned ~0.25 ~0.25 ~0.25 if entity @s[dx=0] run damage @s 2 mob_attack by @n[tag=ch_custom_entity.collision,scores={eii.entity_id=$(id)}]
  