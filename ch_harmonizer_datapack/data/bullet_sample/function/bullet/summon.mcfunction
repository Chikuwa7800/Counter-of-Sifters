#|| --- CrossRefs --- ||#
#|| @bullet_sample:bullet/summon
#||
#||    # function
#||        @bullet_sample:_sample_bullet_summon
#||        @ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_1
#||        @ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_2
#||        @ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_3
#||        @ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_4
#||        @ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_5
#||        @ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_6
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/summon_orbs
#||
#|| ------ End ------ ||#
## 召喚
 # タグ付け
  tag @s add bullet.shot
 # 弾召喚 with コマンドマクロ
  $execute summon item_display run function bullet_sample:bullet/init {"damage_type":"$(damage_type)","speed":$(speed),"damage":$(damage),"head_damage":$(head_damage),"gravity":$(gravity),"tick":"$(tick)","hit":"$(hit)","delete_time":$(delete_time),"model":"$(model)"}
 # タグ消し
  tag @s remove bullet.shot
  