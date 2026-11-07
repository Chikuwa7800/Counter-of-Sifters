#|| --- CrossRefs --- ||#
#|| @bullet_sample:bullet/head_damage
#||
#||    # function
#||        @bullet_sample:bullet/_head_shot
#||
#|| ------ End ------ ||#
## ダメージ代入
  $execute unless entity @e[limit=1,scores={bullet.entity_id=$(owner)},tag=ch_custom_entity.collision] run return run damage @s $(head_damage) $(damage_type) by @n[tag=bullet.normal_bullet]
  $damage @s $(head_damage) $(damage_type) by @n[tag=bullet.normal_bullet] from @e[limit=1,scores={bullet.entity_id=$(owner)},tag=ch_custom_entity.collision]
  