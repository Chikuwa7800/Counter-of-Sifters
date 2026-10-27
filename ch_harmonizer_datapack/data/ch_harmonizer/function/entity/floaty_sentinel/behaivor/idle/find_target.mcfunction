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
  function ch_harmonizer:entity/floaty_sentinel/animation/reset
  execute as @p[gamemode=!creative,gamemode=!spectator] run function ch_harmonizer:entity/floaty_sentinel/behaivor/targeting
