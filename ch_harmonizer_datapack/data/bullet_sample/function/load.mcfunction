#|| --- CrossRefs --- ||#
#|| @bullet_sample:load
#||
#||    # tags/function
#||        @minecraft:load
#||
#|| ------ End ------ ||#
## スコア設定
 # エンティティid
  scoreboard objectives add bullet.entity_id dummy
 # 弾の再帰
  scoreboard objectives add bullet.bullet.rerun dummy
 # 弾の経過時間
  scoreboard objectives add bullet.bullet.tick dummy
 # 弾のダメージ
  scoreboard objectives add bullet.bullet.damage dummy
 # 10
  scoreboard objectives add bullet.10 dummy
  scoreboard players set $bullet.amount bullet.10 10
 # 残弾
  scoreboard objectives add bullet.ammo dummy
 # 元の残弾
  scoreboard objectives add bullet.previous_ammo dummy