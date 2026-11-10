#|| --- CrossRefs --- ||#
#|| @ch_harm_bullet_sample:bullet/move
#||
#||    # function
#||        @ch_harm_bullet_sample:bullet/main
#||
#|| ------ End ------ ||#
## 弾丸移動
 # 次の移動先が読み込み範囲外なら消去
  execute unless loaded ^ ^ ^0.5 run function ch_harm_bullet_sample:bullet/hit_to_ground
 # 移動中の処理
  function ch_harm_bullet_sample:bullet/do_on_moving with entity @s data
 # 等速直線運動とかよくないからね、gravity値を超えると簡易的な重力影響を受ける
  $execute if score @s ch_harm.bullet.ch_harm.bullet.tick matches $(gravity).. run tp @s ~ ~ ~ ~ ~0.5
 # 移動速度分移動
  tp @s ^ ^ ^0.5