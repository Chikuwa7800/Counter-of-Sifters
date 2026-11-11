#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/strike/damage
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/strike/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # ダメージ処理
  $execute rotated as @s rotated ~ 0 positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_harmonizer.custom_ai,dx=0,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed] unless score @s ch_harm_eii.entity_id matches $(id) positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^-2 run damage @s 3 mob_attack by @n[tag=ch_custom_entity.collision,scores={ch_harm_eii.entity_id=$(id)}]