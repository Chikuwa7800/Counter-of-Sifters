#|| --- CrossRefs --- ||#
#|| @bullet_sample:bullet/_head_shot
#||
#||    # function
#||        @bullet_sample:bullet/hit
#||
#|| ------ End ------ ||#
## ヘッドショット
 # 演出
  playsound block.stone.step neutral @a ~ ~ ~ 1 2
  playsound entity.player.attack.strong neutral @a ~ ~ ~ 1 2
 # 当たったエンティティにダメージを与える
  function bullet_sample:bullet/head_damage with entity @n[tag=bullet.normal_bullet] data
 # 弾丸削除
  kill @n[tag=bullet.normal_bullet]