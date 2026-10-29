## 召喚
 # タグ付け
  tag @s add bullet.shot
 # 弾召喚 with コマンドマクロ
  $execute summon item_display run function bullet_sample:bullet/init {"damage_type":"$(damage_type)","speed":$(speed),"damage":$(damage),"head_damage":$(head_damage),"gravity":$(gravity),"tick":"$(tick)","hit":"$(hit)","delete_time":$(delete_time),"model":"$(model)"}
 # タグ消し
  tag @s remove bullet.shot
  