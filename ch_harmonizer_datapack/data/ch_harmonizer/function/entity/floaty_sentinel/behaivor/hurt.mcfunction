#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/hurt
#||
#|| ------ End ------ ||#
## ダメージ喰らった！痛い！
 # 音
  playsound ch_harmonizer:entity.harmonizer.hurt hostile @a ~ ~ ~ 2 1
 # 耐久力を減少
  execute if score @s[tag=!ch_floaty_sentinel.stuned] ch_custom_entity.hurted_damage matches 1000.. run function ch_harmonizer:entity/floaty_sentinel/animation/stun/play
  execute if score @s[tag=!ch_floaty_sentinel.stuned_in_buff,tag=ch_harmonizer.root.animation.buff] ch_custom_entity.hurted_damage matches 100.. if score @s ch_custom_entity.animation.tick matches 30..300 run function ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/play
  
 #デスポーンスコアをリセット
  scoreboard players reset @s ch_harmonizer.despawn
  