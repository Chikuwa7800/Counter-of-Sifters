#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/scratch/damage
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/animation/scratch/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # パーティクル
  execute rotated as @s run particle dust{color:12642559,scale:1} ^0.5 ^ ^ 0.125 0.125 0.125 0 4
  execute rotated as @s run particle dust{color:12642559,scale:1} ^ ^ ^ 0.125 0.125 0.125 0 4
  execute rotated as @s run particle dust{color:12642559,scale:1} ^-0.5 ^ ^ 0.125 0.125 0.125 0 4
 # ダメージ処理
  $execute rotated as @s positioned ^0.5 ^ ^ positioned ~-0.25 ~-0.25 ~-0.25 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=0] positioned ~-0.5 ~-0.5 ~-0.5 if entity @s[dx=0] run damage @s 3 mob_attack by @n[tag=ch_custom_entity.collision,scores={ch_harm_eii.entity_id=$(id)}]
  $execute rotated as @s positioned ^ ^ ^ positioned ~-0.25 ~-0.25 ~-0.25 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=0] positioned ~-0.5 ~-0.5 ~-0.5 if entity @s[dx=0] run damage @s 3 mob_attack by @n[tag=ch_custom_entity.collision,scores={ch_harm_eii.entity_id=$(id)}]
  $execute rotated as @s positioned ^-0.5 ^ ^ positioned ~-0.25 ~-0.25 ~-0.25 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=0] positioned ~-0.5 ~-0.5 ~-0.5 if entity @s[dx=0] run damage @s 3 mob_attack by @n[tag=ch_custom_entity.collision,scores={ch_harm_eii.entity_id=$(id)}]
  