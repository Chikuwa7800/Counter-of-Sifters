#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
## ランダム行動
 # アイドル状態なら実行切り上げ
  execute if entity @s[tag=ch_harmonizer.root.behave.idle] run return fail

 # ターゲット違うね君
  $execute on vehicle on target unless score @s ch_harm_eii.entity_id matches $(targeting_id) run function ch_harmonizer:entity/crested_sentinel/behaivor/targeting

 # ターゲットが居なくなるとターゲット再選択
   $execute unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..32,predicate=ch_harmonizer:not_invulnerable] run return run function ch_harmonizer:entity/crested_sentinel/behaivor/set_target

 # ターゲットが近くにいるかどうか
   $execute unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..15,predicate=ch_harmonizer:not_invulnerable] run return run function ch_harmonizer:entity/crested_sentinel/behaivor/can_move
 # 攻撃選択
  function ch_harmonizer:entity/crested_sentinel/behaivor/cannot_move
  execute store result score @s ch_harmonizer.random run random value 1..2
  execute if score @s ch_harmonizer.random matches 1 unless score @s ch_harmonizer.attack.cooldown.1 matches 1.. run return run function ch_harmonizer:entity/crested_sentinel/animation/range/play
  $execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..7,predicate=ch_harmonizer:not_invulnerable] if score @s ch_harmonizer.random matches 2 unless score @s ch_harmonizer.attack.cooldown.2 matches 1.. run return run function ch_harmonizer:entity/crested_sentinel/animation/escape/play

