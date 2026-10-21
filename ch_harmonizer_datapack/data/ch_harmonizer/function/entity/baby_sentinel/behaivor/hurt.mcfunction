#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#
## ダメージ喰らった！痛い！
 # 音
  playsound entity.player.hurt hostile @a ~ ~ ~ 1 1
  
 #デスポーンスコアをリセット
  scoreboard players reset @s ch_harmonizer.despawn