#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
## ランダム行動
 # ターゲットが居なくなるとターゲット再選択
   $execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..32,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/crested_sentinel/behaivor/set_target

 # ターゲットが近くにいるかどうか
   $execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..10,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/crested_sentinel/behaivor/can_move
 # 攻撃選択
  function ch_harmonizer:entity/crested_sentinel/behaivor/cannot_move
  execute store result score @s ch_harmonizer.random run random value 1..2
  execute if score @s ch_harmonizer.random matches 1 unless score @s ch_harmonizer.attack.cooldown.1 matches 1.. run return run function ch_harmonizer:entity/crested_sentinel/animation/range/play
  $execute if entity @a[scores={eii.entity_id=$(targeting_id)},distance=..5,gamemode=!creative,gamemode=!spectator] if score @s ch_harmonizer.random matches 2 unless score @s ch_harmonizer.attack.cooldown.2 matches 1.. run return run function ch_harmonizer:entity/crested_sentinel/animation/escape/play
  scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.2=1..}] ch_harmonizer.attack.cooldown.2 1
