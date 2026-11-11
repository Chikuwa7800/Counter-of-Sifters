#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/swipe/damage
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/swipe/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # ダメージ処理
  $execute rotated as @s positioned ^ ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] unless score @s ch_harm_eii.entity_id matches $(id) run damage @s 3 mob_attack by @n[tag=z_ch_harmonizer_model.floaty_sentinel.locator.collision,scores={ch_harm_eii.entity_id=$(id)}]
  