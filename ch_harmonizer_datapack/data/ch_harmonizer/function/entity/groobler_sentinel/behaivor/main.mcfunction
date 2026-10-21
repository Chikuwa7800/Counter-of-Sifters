#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
## ランダム行動
 # ターゲットが居なくなるとターゲット再選択
   $execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..32,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/groobler_sentinel/behaivor/set_target

 # ターゲットが近くにいるかどうか
   $execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..5,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/groobler_sentinel/behaivor/can_move
 # 攻撃選択
  function ch_harmonizer:entity/groobler_sentinel/behaivor/cannot_move
  $execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..2.25,gamemode=!creative,gamemode=!spectator] unless score @s ch_harmonizer.attack.cooldown.1 matches 1.. run return run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/play
  $execute if entity @a[scores={eii.entity_id=$(targeting_id)},distance=..2.25,gamemode=!creative,gamemode=!spectator] unless score @s ch_harmonizer.attack.cooldown.2 matches 1.. run return run function ch_harmonizer:entity/groobler_sentinel/animation/strike/play
  scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.2=1..}] ch_harmonizer.attack.cooldown.2 1
