#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/attack
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/random_root
#||
#|| ------ End ------ ||#
## 攻撃

 # ダイスロールスターツ！！
  execute store result score @s ch_harmonizer.random run random value 1..2

 # 1の場合スワイプ
  execute if score @s ch_harmonizer.random matches 1 if entity @s[tag=!ch_harmonizer.root.behaive.swiped] run return run function ch_harmonizer:entity/harmonizer/animation/move/play {"after_attack":"ch_harmonizer:entity/harmonizer/animation/swipe/play"}

 # 2の場合グラビティスラム
  execute if entity @s[tag=!ch_harmonizer.root.behaive.gravity_slamed] run function ch_harmonizer:entity/harmonizer/animation/move/play {"after_attack":"ch_harmonizer:entity/harmonizer/animation/gravity_slam/play"}