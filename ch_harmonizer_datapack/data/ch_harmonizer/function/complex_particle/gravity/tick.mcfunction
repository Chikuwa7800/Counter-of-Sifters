#タイマー設定
  execute unless entity @s[scores={ch_harmonizer.complex_particles.tick=0..}] run scoreboard players set @s ch_harmonizer.complex_particles.tick 0

#タイマーを動かす
 scoreboard players add @s ch_harmonizer.complex_particles.tick 1

#テキストディスプレイの中身を書き換える
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run data modify entity @s text_opacity set value 0
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s text_opacity set value 30
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s text_opacity set value 80
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s text_opacity set value 230
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s text_opacity set value 130
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run data modify entity @s text_opacity set value 180
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run data modify entity @s text_opacity set value 230
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=8}] run data modify entity @s text_opacity set value 255

  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[6f,1f,6f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[5.5f,1f,5.5f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[5f,1f,5f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[4.5f,1f,4.5f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=13}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[4f,1f,4f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=15}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[3.5f,1f,3.5f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=17}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[3f,1f,3f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=18}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[2f,1f,2f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=19}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[1f,1f,1f]}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=20}] run data modify entity @s transformation set value {left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3f,0f,0f],scale:[0f,1f,0f]}

  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=13}] run data modify entity @s text_opacity set value 230
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=15}] run data modify entity @s text_opacity set value 180
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=17}] run data modify entity @s text_opacity set value 130
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=18}] run data modify entity @s text_opacity set value 80
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=19}] run data modify entity @s text_opacity set value 30
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=20}] run data modify entity @s text_opacity set value 0

 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=20..}] run kill @s