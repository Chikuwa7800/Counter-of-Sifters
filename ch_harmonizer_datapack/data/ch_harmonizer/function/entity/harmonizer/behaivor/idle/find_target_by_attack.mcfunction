#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target_by_attack
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/hurt
#||
#|| ------ End ------ ||#
 # 座っていたら解除
  execute if entity @s[tag=ch_harmonizer.root.animation.sit,tag=ch_harmonizer.root.animation.sit_loop] run function ch_harmonizer:entity/harmonizer/animation/sit/end_play

## ターゲティング
 $execute if score $ch_harmonizer.gamerule.pvp ch_harmonizer.amount matches 0 as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[type=player] run return fail

 $execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=player,distance=..48] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run tag @s add ch_harmonizer.player.attacked_to_harmonizer.$(id)
 $execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=player,distance=..48] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run tag @s add ch_harmonizer.player.attacked_to_harmonizer

 $execute if entity @s[tag=ch_harmonizer.root.has_target] as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_fly,tag=!ch_custom_entity.collision,distance=..48] run return fail
 $execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=!#ch_harm_bullet_sample:cannot_hurt_entities,distance=..48,tag=!ch_harmonizer.is_tamed] if score @s ch_harm_eii.entity_id matches $(tamed_by) run return fail

 # 対象に攻撃者判定
  $execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,distance=..48,type=!#ch_harm_bullet_sample:cannot_hurt_entities] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run tag @s add ch_harmonizer.is_violence.$(id)
  $execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,distance=..48,type=!#ch_harm_bullet_sample:cannot_hurt_entities] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run tag @s add ch_harmonizer.is_violence

 # ターゲット設定
  tag @s add ch_harmonizer.root.has_permanent_target
  scoreboard players reset @s ch_harmonizer.target.id
  $execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=!#ch_harm_bullet_sample:cannot_hurt_entities,distance=..48] unless score @s ch_harm_eii.entity_id matches $(tamed_by) run function ch_harmonizer:entity/harmonizer/behaivor/targeting {"id":$(id)}
