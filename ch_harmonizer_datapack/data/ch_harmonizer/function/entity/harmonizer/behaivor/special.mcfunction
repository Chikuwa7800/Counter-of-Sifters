#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/special
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/random_root
#||
#|| ------ End ------ ||#
## 特殊行動
  
 # ダイスロールスターツ！！
  function ch_harmonizer:entity/harmonizer/behaivor/random with entity @s data

 # 1の場合咆哮
  execute if entity @s[tag=ch_harmonizer.root.has_owner] if score @s ch_harmonizer.random matches 1 if entity @s[tag=!ch_harmonizer.root.behaive.roared] run return run function ch_harmonizer:entity/harmonizer/animation/roar/play

  $execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=player] if score @s ch_harmonizer.random matches 1 if score $ch_harmonizer.number.players ch_harmonizer.amount matches 1..2 if entity @s[tag=!ch_harmonizer.root.behaive.roared] unless score $ch_harmonizer.number.sifters ch_harmonizer.amount matches 5.. run return run function ch_harmonizer:entity/harmonizer/animation/roar/play
  $execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=player] if score @s ch_harmonizer.random matches 1 if score $ch_harmonizer.number.players ch_harmonizer.amount matches 3.. if entity @s[tag=!ch_harmonizer.root.behaive.roared] unless score $ch_harmonizer.number.sifters ch_harmonizer.amount matches 8.. run return run function ch_harmonizer:entity/harmonizer/animation/roar/play

  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=!player] if score @s ch_harmonizer.random matches 1..2 if score $ch_harmonizer.number.players ch_harmonizer.amount matches 1..2 unless score $ch_harmonizer.number.sifters ch_harmonizer.amount matches 5.. run return run function ch_harmonizer:entity/harmonizer/animation/roar/play
  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=!player] if score @s ch_harmonizer.random matches 1..2 if score $ch_harmonizer.number.players ch_harmonizer.amount matches 3.. unless score $ch_harmonizer.number.sifters ch_harmonizer.amount matches 8.. run return run function ch_harmonizer:entity/harmonizer/animation/roar/play

 # 2の場合支援
  execute unless entity @s[tag=ch_harmonizer.root.has_owner] if entity @s[tag=!ch_harmonizer.root.behaive.buffed] if entity @e[tag=ch_harmonizer.sifters_without_harmonizer,distance=..20] run return run function ch_harmonizer:entity/harmonizer/animation/buff/play
  $execute if entity @s[tag=ch_harmonizer.root.has_owner] if entity @s[tag=!ch_harmonizer.root.behaive.buffed] if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=..20] run function ch_harmonizer:entity/harmonizer/animation/buff/play
