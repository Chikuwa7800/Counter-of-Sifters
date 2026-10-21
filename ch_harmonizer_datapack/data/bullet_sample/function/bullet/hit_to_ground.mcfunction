## 弾が地面に当たったり
 # tag
  tag @s add bullet.bullet.hitted
 # 演出
  playsound block.stone.step neutral @a ~ ~ ~ 0.5 2
 # 処理
  $function $(hit)
 # 弾丸は消える
  kill @s