#|| --- CrossRefs --- ||#
#|| @ch_harm_bullet_sample:bullet/init
#||
#||    # function
#||        @ch_harm_bullet_sample:bullet/summon
#||
#|| ------ End ------ ||#
## 状態決め
 # 識別タグ付け
  tag @s add ch_harm.bullet.bullet
  tag @s add ch_harm.bullet.normal_bullet
 # 識別番号をスコアとエンティティデータ両方に振り分け
  # エンティティデータに振り分け
   execute store result score @s ch_harm.bullet.entity_id run scoreboard players get @n[tag=ch_harm.bullet.shot] ch_harm.bullet.entity_id
  # スコアに振り分け
   execute store result entity @s data."owner" float 1 run scoreboard players get @n[tag=ch_harm.bullet.shot] ch_harm.bullet.entity_id
 # エンティティデータにattribute的なのを代入
  $data merge entity @s {item:{id:acacia_button,components:{item_model:"$(model)"}},teleport_duration:1,shadow_radius:0.1,shadow_strength:1,data:{"damage_type":"$(damage_type)","speed":"$(speed)","damage":"$(damage)","head_damage":"$(head_damage)","gravity":"$(gravity)","tick":"$(tick)","hit":"$(hit)","delete_time":$(delete_time)}}
 # 弾丸の向きをオーナーと一致させる
  rotate @s ~ ~