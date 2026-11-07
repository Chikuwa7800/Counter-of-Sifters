#|| --- CrossRefs --- ||#
#|| @bullet_sample:bullet/hit
#||
#||    # function
#||        @bullet_sample:bullet/check_hit
#||
#|| ------ End ------ ||#
## エンティティヒット
 # ヒット処理
  $execute as @n[tag=bullet.normal_bullet] run function $(hit)
 # tag
  tag @n[tag=bullet.normal_bullet] add bullet.bullet.hitted
 # 当たった地点にマーカー配置
  summon marker ~ ~ ~ {Tags:["bullet.bullet.hit"]}
 # 判定
  # ヘッドショット(エンティティ視点から1ブロック内)
   execute at @s anchored eyes positioned ^ ^ ^0.001 positioned ~-0.5 ~-0.5 ~-0.5 if entity @n[type=marker,tag=bullet.bullet.hit,dx=0,dy=0,dz=0] positioned ~0.5 ~0.5 ~0.5 run function bullet_sample:bullet/_head_shot
  # その他(ボディショット)
   execute at @s anchored eyes positioned ^ ^ ^0.001 positioned ~-0.5 ~-0.5 ~-0.5 unless entity @n[type=marker,tag=bullet.bullet.hit,dx=0,dy=0,dz=0] at @s anchored eyes positioned ^ ^ ^0.001 run function bullet_sample:bullet/_body_shot
   
 # マーカーキル
  kill @n[type=marker,tag=bullet.bullet.hit]