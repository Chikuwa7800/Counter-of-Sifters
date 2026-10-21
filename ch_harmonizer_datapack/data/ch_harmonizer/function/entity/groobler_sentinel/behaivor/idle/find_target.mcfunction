#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/idle/find_target
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/idle/tick
#||
#|| ------ End ------ ||#
## ターゲティング
 # アイドル状態か確認
  execute unless entity @s[tag=ch_harmonizer.root.behaive.idle] run return fail
 # 最も近いやつがターゲット
  scoreboard players reset @s ch_harmonizer.target.id
  execute as @p[gamemode=!creative,gamemode=!spectator,distance=..32] run function ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
 # 発見
  function ch_harmonizer:entity/groobler_sentinel/animation/reset
  function ch_harmonizer:entity/groobler_sentinel/animation/idle_hostile/play