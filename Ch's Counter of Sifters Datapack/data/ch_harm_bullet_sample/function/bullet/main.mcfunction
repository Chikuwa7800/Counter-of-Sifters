#|| --- CrossRefs --- ||#
#|| @ch_harm_bullet_sample:bullet/main
#||
#||    # function
#||        @ch_harm_bullet_sample:tick
#||
#|| ------ End ------ ||#
## 弾丸メイン処理
 # スコア増加
  scoreboard players add @s ch_harm.bullet.ch_harm.bullet.tick 1
 # 飛ぶ！
  function ch_harm_bullet_sample:bullet/move with entity @s data
 # 指定tick飛んだら弾を削除
  $execute if entity @s[scores={ch_harm.bullet.ch_harm.bullet.tick=$(delete_time)..}] run function ch_harm_bullet_sample:bullet/hit_to_ground
