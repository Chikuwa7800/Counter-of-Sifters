#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/random_root
#||
#|| ------ End ------ ||#
## ランダム行動
 # アイドル状態なら実行切り上げ
  execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run return fail
 # ターゲット選択
  # ターゲットが居なくなるとターゲット再選択
   $execute unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..40,predicate=ch_harmonizer:not_invulnerable] run return run function ch_harmonizer:entity/harmonizer/behaivor/set_target with entity @s data
  # 攻撃回数保存
   scoreboard players add @s ch_harmonizer.attacked_amount 1
  # 3行動するとターゲット再選択
   execute if score @s ch_harmonizer.attacked_amount matches 4.. run function ch_harmonizer:entity/harmonizer/behaivor/set_target with entity @s data

 # ダイスロールスターツ！！
  function ch_harmonizer:entity/harmonizer/behaivor/random with entity @s data
 
 # 1の場合攻撃
  execute if score @s ch_harmonizer.random matches 1 run return run function ch_harmonizer:entity/harmonizer/behaivor/attack with entity @s data

 # 2の場合特殊
  function ch_harmonizer:entity/harmonizer/behaivor/special with entity @s data