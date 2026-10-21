#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
## ランダム行動
 # ターゲットが居なくなるとターゲット再選択
   $execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..32,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/baby_sentinel/behaivor/set_target

 # ターゲットが近くにいるかどうか
   $execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..1.5,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/baby_sentinel/behaivor/can_move
 # 攻撃選択
  function ch_harmonizer:entity/baby_sentinel/behaivor/cannot_move
  execute unless score @s ch_harmonizer.attack.cooldown.1 matches 1.. run return run function ch_harmonizer:entity/baby_sentinel/animation/bite/play
