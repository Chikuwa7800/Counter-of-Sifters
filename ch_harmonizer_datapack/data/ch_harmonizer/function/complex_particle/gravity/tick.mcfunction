#タイマー設定
  execute unless entity @s[scores={ch_harmonizer.complex_particles.tick=0..}] run scoreboard players set @s ch_harmonizer.complex_particles.tick 0

#タイマーを動かす
 scoreboard players add @s ch_harmonizer.complex_particles.tick 1

#テキストディスプレイの中身を書き換える
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[1f,1f,2f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[2f,2f,2f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[2f,2f,2f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[2f,1.75f,2f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[2f,1.5f,2f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run data modify entity @s text_opacity set value 230
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run data modify entity @s text_opacity set value 205
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=8}] run data modify entity @s text_opacity set value 180
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run data modify entity @s text_opacity set value 155
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=10}] run data modify entity @s text_opacity set value 130
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11}] run data modify entity @s text_opacity set value 105
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=12}] run data modify entity @s text_opacity set value 80
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=13}] run data modify entity @s text_opacity set value 55
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=14}] run data modify entity @s text_opacity set value 30
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=15}] run data modify entity @s text_opacity set value 5
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=16}] run data modify entity @s text_opacity set value 0

 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=17..}] run kill @s