#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/tick
#||
#|| ------ End ------ ||#
## ターゲティング
 # アイドル状態か確認
 
  execute unless entity @s[tag=ch_harmonizer.root.behaive.idle] run return fail
 # 最も近いやつがターゲット
  scoreboard players reset @s ch_harmonizer.target.id
  $execute if entity @s[tag=ch_harmonizer.root.has_owner] as @n[predicate=ch_harmonizer:not_invulnerable,tag=ch_harmonizer.is_violence.$(id),tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}

  $execute if entity @s[tag=ch_harmonizer.root.has_owner] as @n[predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters,type=!player,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}

  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] as @n[predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters] run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}

 # 咆哮
  function ch_harmonizer:entity/harmonizer/animation/reset
  function ch_harmonizer:entity/harmonizer/animation/roar/play
  