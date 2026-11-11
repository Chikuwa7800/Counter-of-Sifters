#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/set_target
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/random_root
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
  $execute if entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..10,predicate=ch_harmonizer:not_invulnerable,tag=ch_harmonizer.is_violence.$(id),limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}
  $execute if entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..20,predicate=ch_harmonizer:not_invulnerable,tag=ch_harmonizer.is_violence.$(id),limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}
  $execute if entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..30,predicate=ch_harmonizer:not_invulnerable,tag=ch_harmonizer.is_violence.$(id),limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}

  $execute if entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..10,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters,type=!player,limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}
  $execute if entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..20,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters,type=!player,limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}
  $execute if entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..30,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters,type=!player,limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}

  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..10,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters,limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}
  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..20,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters,limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}
  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..30,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters,limit=1,sort=random,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}
 # ターゲットが見つからない場合はアイドル状態へ
  function ch_harmonizer:entity/harmonizer/behaivor/idle/start