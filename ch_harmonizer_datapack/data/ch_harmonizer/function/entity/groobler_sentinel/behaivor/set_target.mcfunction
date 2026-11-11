#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/set_target
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
## ターゲット選択
 # 行動回数リセット
  scoreboard players reset @s ch_harmonizer.attacked_amount
 # 元ターゲットが永続的なターゲットの場合失敗
  execute if entity @s[tag=ch_harmonizer.root.has_permanent_target] if score @n[predicate=ch_harmonizer:aliving,predicate=ch_harmonizer:not_invulnerable] ch_harm_eii.entity_id = @s ch_harmonizer.target.id run return fail
 # 現ターゲティングを解除
  scoreboard players reset @s ch_harmonizer.target.id
  tag @s remove ch_harmonizer.root.has_target
  tag @s remove ch_harmonizer.root.has_permanent_target
 # 再ターゲット
  execute as @n[distance=..32,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters] run return run function ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
 # ターゲットが見つからない場合はアイドル状態へ
  function ch_harmonizer:entity/groobler_sentinel/behaivor/idle/start