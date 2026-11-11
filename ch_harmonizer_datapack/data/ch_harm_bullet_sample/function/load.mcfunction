#|| --- CrossRefs --- ||#
#|| @ch_harm_bullet_sample:load
#||
#||    # tags/function
#||        @minecraft:load
#||
#|| ------ End ------ ||#
## スコア設定
 # エンティティid
  scoreboard objectives add ch_harm.bullet.entity_id dummy
 # 弾の再帰
  scoreboard objectives add ch_harm.bullet.ch_harm.bullet.rerun dummy
 # 弾の経過時間
  scoreboard objectives add ch_harm.bullet.ch_harm.bullet.tick dummy
 # 弾のダメージ
  scoreboard objectives add ch_harm.bullet.ch_harm.bullet.damage dummy
 # 10
  scoreboard objectives add ch_harm.bullet.10 dummy
  scoreboard players set $ch_harm.bullet.amount ch_harm.bullet.10 10
 # 残弾
  scoreboard objectives add ch_harm.bullet.ammo dummy
 # 元の残弾
  scoreboard objectives add ch_harm.bullet.previous_ammo dummy