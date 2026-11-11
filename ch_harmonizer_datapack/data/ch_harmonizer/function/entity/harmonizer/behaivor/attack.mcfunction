#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/attack
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/random_root
#||
#|| ------ End ------ ||#
## 攻撃

 # ダイスロールスターツ！！
  function ch_harmonizer:entity/harmonizer/behaivor/random with entity @s data

 # 1の場合スワイプ
  $execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=player] if score @s ch_harmonizer.random matches 1 if entity @s[tag=!ch_harmonizer.root.behaive.swiped] run return run function ch_harmonizer:entity/harmonizer/animation/move/play {"after_attack":"ch_harmonizer:entity/harmonizer/animation/swipe/play"}
  execute if entity @s[tag=ch_harmonizer.root.has_owner] if score @s ch_harmonizer.random matches 1 if entity @s[tag=!ch_harmonizer.root.behaive.swiped] run return run function ch_harmonizer:entity/harmonizer/animation/move/play {"after_attack":"ch_harmonizer:entity/harmonizer/animation/swipe/play"}
  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=!player] if score @s ch_harmonizer.random matches 1 run return run function ch_harmonizer:entity/harmonizer/animation/move/play {"after_attack":"ch_harmonizer:entity/harmonizer/animation/swipe/play"}

 # 2の場合グラビティスラム
  $execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=player] if entity @s[tag=!ch_harmonizer.root.behaive.gravity_slamed] run return run function ch_harmonizer:entity/harmonizer/animation/move/play {"after_attack":"ch_harmonizer:entity/harmonizer/animation/gravity_slam/play"}
  execute if entity @s[tag=ch_harmonizer.root.has_owner] if entity @s[tag=!ch_harmonizer.root.behaive.gravity_slamed] run return run function ch_harmonizer:entity/harmonizer/animation/move/play {"after_attack":"ch_harmonizer:entity/harmonizer/animation/gravity_slam/play"}
  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=!player] run function ch_harmonizer:entity/harmonizer/animation/move/play {"after_attack":"ch_harmonizer:entity/harmonizer/animation/gravity_slam/play"}