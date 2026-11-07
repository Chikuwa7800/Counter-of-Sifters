#|| --- CrossRefs --- ||#
#|| @bullet_sample:bullet/main
#||
#||    # function
#||        @bullet_sample:tick
#||
#|| ------ End ------ ||#
## 弾丸メイン処理
 # スコア増加
  scoreboard players add @s bullet.bullet.tick 1
 # 飛ぶ！
  function bullet_sample:bullet/move with entity @s data
 # 指定tick飛んだら弾を削除
  $execute if entity @s[scores={bullet.bullet.tick=$(delete_time)..}] run function bullet_sample:bullet/hit_to_ground
