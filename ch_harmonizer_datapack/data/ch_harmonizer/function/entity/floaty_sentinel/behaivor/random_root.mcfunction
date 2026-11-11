#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/behaivor/random_root
#||
#|| ------ End ------ ||#
## ランダム行動
 # アイドル状態なら実行切り上げ
  execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run return fail
  
 # ターゲット選択
  # ターゲットが居なくなるとターゲット再選択
   $execute unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..32,predicate=ch_harmonizer:not_invulnerable] run return run function ch_harmonizer:entity/floaty_sentinel/behaivor/set_target
  # 攻撃回数保存
   scoreboard players add @s ch_harmonizer.attacked_amount 1
  # 3行動するとターゲット再選択
   execute if score @s ch_harmonizer.attacked_amount matches 4.. run function ch_harmonizer:entity/floaty_sentinel/behaivor/set_target

function ch_harmonizer:entity/floaty_sentinel/animation/reset

 # ダイスロールスターツ！！
  execute store result score @s ch_harmonizer.random run random value 1..4
 
 # 1の場合強化
 execute if score @s ch_harmonizer.random matches 1..3 if entity @e[tag=ch_harmonizer.sifters,distance=0.01..20] run return run function ch_harmonizer:entity/floaty_sentinel/animation/buff/play

 # 2の場合攻撃
 function ch_harmonizer:entity/floaty_sentinel/animation/move/play