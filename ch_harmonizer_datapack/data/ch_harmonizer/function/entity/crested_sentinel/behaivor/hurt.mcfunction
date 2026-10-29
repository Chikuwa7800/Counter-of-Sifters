#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#
## ダメージ喰らった！痛い！
 # 音
  playsound ch_harmonizer:entity.crested_sentinel.hurt hostile @a ~ ~ ~ 1 1
 # 耐久力を減少
  execute if score @s[tag=!ch_crested_sentinel.stuned] ch_custom_entity.hurted_damage >= @s ch_harmonizer.poise if score @s ch_custom_entity.health.now matches 1.. run function ch_harmonizer:entity/crested_sentinel/animation/stun/play
  
 #デスポーンスコアをリセット
  scoreboard players reset @s ch_harmonizer.despawn