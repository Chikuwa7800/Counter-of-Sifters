#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:entity/health
#||
#||    # function
#||        @ch_custom_entity:entity/tick_check
#||
#|| ------ End ------ ||#
## 体力管理
 # 現在の体力を取得
  execute store result score @s ch_custom_entity.health.collision run data get entity @s Health 100
  data merge entity @s {Health:1000f}
 # 差が0ならreturn
  execute if score @s ch_custom_entity.health.collision = @n[tag=ch_custom_entity.root] ch_custom_entity.health.now run return run scoreboard players set @s ch_custom_entity.health.collision_damage 0

 # ダメージ計算
  execute store result score @s ch_custom_entity.health.collision_damage run compute entity @s integer ch_custom_entity:damage_compute

 # ダメージ0かよ！return！
  execute if score @s ch_custom_entity.health.collision_damage matches 0 run return fail
  
 # ダメージ適応
  scoreboard players operation @n[tag=ch_custom_entity.root] ch_custom_entity.health.now -= @s ch_custom_entity.health.collision_damage

  scoreboard players operation @n[tag=ch_custom_entity.root] ch_custom_entity.hurted_damage += @s ch_custom_entity.health.collision_damage

 # ダメージ喰らった処理
  $execute as @n[tag=ch_custom_entity.root] at @s run function $(hurt) with entity @s data