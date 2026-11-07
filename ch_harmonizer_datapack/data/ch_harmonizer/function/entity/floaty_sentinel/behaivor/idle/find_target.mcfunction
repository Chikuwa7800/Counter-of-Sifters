#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/behaivor/idle/find_target
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/idle/tick
#||
#|| ------ End ------ ||#
## ターゲティング
 # アイドル状態か確認
  execute unless entity @s[tag=ch_harmonizer.root.behaive.idle] run return fail
 # 最も近いやつがターゲット
  scoreboard players reset @s ch_harmonizer.target.id
  function ch_harmonizer:entity/floaty_sentinel/animation/reset
  execute as @n[distance=..32,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters] run function ch_harmonizer:entity/floaty_sentinel/behaivor/targeting
