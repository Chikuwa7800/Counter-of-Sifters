#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
## ランダム行動
 # アイドル状態なら実行切り上げ
  execute if entity @s[tag=ch_harmonizer.root.behave.idle] run return fail

 # ターゲット違うね君
  $execute on vehicle on target unless score @s ch_harm_eii.entity_id matches $(targeting_id) run function ch_harmonizer:entity/wild_sentinel/behaivor/targeting
  
 # ターゲットが居なくなるとターゲット再選択
   $execute unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..32,predicate=ch_harmonizer:not_invulnerable] run return run function ch_harmonizer:entity/wild_sentinel/behaivor/set_target

 # ターゲットが近くにいるかどうか
   $execute unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..3,predicate=ch_harmonizer:not_invulnerable] run return run function ch_harmonizer:entity/wild_sentinel/behaivor/can_move
 # 攻撃選択
  function ch_harmonizer:entity/wild_sentinel/behaivor/cannot_move
  execute store result score @s ch_harmonizer.random run random value 1..4
  execute if score @s[tag=!ch_harmonizer.root.behave.scratched] ch_harmonizer.random matches 1 unless score @s ch_harmonizer.attack.cooldown.1 matches 1.. run return run function ch_harmonizer:entity/wild_sentinel/animation/scratch/play
  execute if score @s[tag=!ch_harmonizer.root.behave.bite_righted] ch_harmonizer.random matches 2 unless score @s ch_harmonizer.attack.cooldown.2 matches 1.. run return run function ch_harmonizer:entity/wild_sentinel/animation/bite_right/play
  execute if score @s[tag=!ch_harmonizer.root.behave.bite_lefted] ch_harmonizer.random matches 3 unless score @s ch_harmonizer.attack.cooldown.3 matches 1.. run return run function ch_harmonizer:entity/wild_sentinel/animation/bite_left/play
  execute if score @s[tag=!ch_harmonizer.root.behave.backsteped] ch_harmonizer.random matches 4 unless score @s ch_harmonizer.attack.cooldown.4 matches 1.. run return run function ch_harmonizer:entity/wild_sentinel/animation/backstep/play
  scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.4=1..}] ch_harmonizer.attack.cooldown.4 1
