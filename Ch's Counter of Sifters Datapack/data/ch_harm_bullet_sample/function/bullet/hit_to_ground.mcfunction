#|| --- CrossRefs --- ||#
#|| @ch_harm_bullet_sample:bullet/hit_to_ground
#||
#||    # function
#||        @ch_harm_bullet_sample:bullet/check_hit
#||        @ch_harm_bullet_sample:bullet/main
#||        @ch_harm_bullet_sample:bullet/move
#||
#|| ------ End ------ ||#
## 弾が地面に当たったり
 # tag
  tag @s add ch_harm.bullet.ch_harm.bullet.hitted
 # 演出
  playsound block.stone.step neutral @a ~ ~ ~ 0.5 2
 # 処理
  $function $(hit)
 # 弾丸は消える
  kill @s