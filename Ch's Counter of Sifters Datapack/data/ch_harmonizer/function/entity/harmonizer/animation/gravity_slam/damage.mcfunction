#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/gravity_slam/damage
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # 演出
  particle explosion_emitter ~ ~ ~ 0.0 0.0 0.0 0 1
  particle gust_emitter_large ~ ~ ~ 0.0 0.0 0.0 0 1
  execute positioned ~ ~0.5 ~ run function ch_harmonizer:entity/harmonizer/animation/roar/circle {"particle":"poof"}
 # ダメージ処理
  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] rotated as @s positioned ~-6 ~-6 ~-6 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=11,dy=11,dz=11] unless score @s ch_harm_eii.entity_id matches $(id) run damage @s 12 ch_harmonizer:gravity_slam by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={ch_harm_eii.entity_id=$(id)}]
  $execute if entity @s[tag=ch_harmonizer.root.has_owner] rotated as @s positioned ~-6 ~-6 ~-6 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_harmonizer.custom_ai,dx=11,dy=11,dz=11,tag=!ch_harmonizer.is_tamed,tag=ch_harmonizer.is_violence.$(id)] unless score @s ch_harm_eii.entity_id matches $(tamed_by) unless score @s ch_harm_eii.entity_id matches $(id) run damage @s 12 ch_harmonizer:gravity_slam by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={ch_harm_eii.entity_id=$(id)}]
