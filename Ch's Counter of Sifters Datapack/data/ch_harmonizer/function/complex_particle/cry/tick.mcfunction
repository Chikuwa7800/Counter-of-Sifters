#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/cry/tick
#||
#||    # function
#||        @ch_harmonizer:complex_particle/tick
#||
#|| ------ End ------ ||#
#タイマー設定
  execute unless entity @s[scores={ch_harmonizer.complex_particles.tick=0..}] run scoreboard players set @s ch_harmonizer.complex_particles.tick 0

#タイマーを動かす
 scoreboard players add @s ch_harmonizer.complex_particles.tick 1

#テキストディスプレイの中身を書き換える
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.5f,2.5f,2.5f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[4.5f,4.5f,4.5f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[5.5f,5.5f,5.5f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,6f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.5f,2.5f,2.5f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}
 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7..}] run kill @s