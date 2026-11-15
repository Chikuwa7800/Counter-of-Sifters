#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/bite_left/damage
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/animation/bite_left/tick
#||        @ch_harmonizer:entity/wild_sentinel/animation/bite_right/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # ダメージ処理
  $execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=0] run damage @s 3 mob_attack by @n[tag=ch_custom_entity.collision,scores={ch_harm_eii.entity_id=$(id)}]
  