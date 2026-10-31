#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/scratch/damage
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/scratch/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # ダメージ処理
  $execute rotated as @s positioned ^ ^ ^ positioned ~-1 ~-1 ~-1 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=1,dy=1,dz=1] run damage @s 3 mob_attack by @n[tag=z_ch_harmonizer_model.floaty_sentinel.locator.collision,scores={eii.entity_id=$(id)}]
  