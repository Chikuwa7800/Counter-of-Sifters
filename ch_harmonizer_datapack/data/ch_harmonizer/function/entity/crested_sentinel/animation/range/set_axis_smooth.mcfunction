#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/set_axis_smooth
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/roar/tick
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/tick
#||        @ch_harmonizer:entity/harmonizer/behaivor/set_axis_smooth
#||        @ch_harmonizer:entity/wild_sentinel/animation/backstep/tick
#||        @ch_harmonizer:entity/wild_sentinel/animation/bite_left/tick
#||        @ch_harmonizer:entity/wild_sentinel/animation/bite_right/tick
#||        @ch_harmonizer:entity/wild_sentinel/animation/scratch/tick
#||        @ch_harmonizer:entity/wild_sentinel/rotate
#||
#|| ------ End ------ ||#
##滑らかなホーミング

 #角度を取得
  execute store result score @s ch_harmonizer.axis_x run data get entity @s Rotation[0] 10000

 #回転角度設定
  $execute unless entity @e[scores={eii.entity_id=$(target)},limit=1,distance=..5] run scoreboard players set @s ch_harmonizer.axis_angle 100000
  $execute if entity @e[scores={eii.entity_id=$(target)},limit=1,distance=..5] run scoreboard players set @s ch_harmonizer.axis_angle 75000
  $execute rotated as @s positioned as @e[scores={eii.entity_id=$(target)},limit=1] \
  positioned ^-10000 ^ ^ positioned as @s[distance=..10001] \
  rotated as @s positioned as @e[scores={eii.entity_id=$(target)},limit=1] \
  positioned ^10000 ^ ^ positioned as @s[distance=..10001] run scoreboard players set @s ch_harmonizer.axis_angle 25000
  $execute rotated as @s positioned as @e[scores={eii.entity_id=$(target)},limit=1] \
  positioned ^-10000 ^ ^ positioned as @s[distance=..10000.5] \
  rotated as @s positioned as @e[scores={eii.entity_id=$(target)},limit=1] \
  positioned ^10000 ^ ^ positioned as @s[distance=..10000.5] run scoreboard players set @s ch_harmonizer.axis_angle 10000

 #回転角度加算
  $execute rotated as @s positioned as @e[scores={eii.entity_id=$(target)},limit=1] \
  positioned ^-10000 ^ ^ positioned as @s[distance=..10000] run scoreboard players operation @s ch_harmonizer.axis_x -= @s ch_harmonizer.axis_angle
  
  $execute rotated as @s positioned as @e[scores={eii.entity_id=$(target)},limit=1] \
  positioned ^10000 ^ ^ positioned as @s[distance=..10000] run scoreboard players operation @s ch_harmonizer.axis_x += @s ch_harmonizer.axis_angle


$execute if block ~ ~-0.5 ~ #bullet_sample:no_collision facing entity @e[scores={eii.entity_id=$(target)},limit=1] feet run rotate @s 0 ~-20
 #回転角度代入
  execute store result entity @s Rotation[0] float 0.0001 run scoreboard players get @s ch_harmonizer.axis_x

scoreboard players add @s ch_harmonizer.set_axis_rerun 1
scoreboard players reset @s ch_harmonizer.set_axis_rerun

