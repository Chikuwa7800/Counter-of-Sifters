#タイマー設定
  execute unless entity @s[scores={ch_harmonizer.complex_particles.tick=0..}] run scoreboard players set @s ch_harmonizer.complex_particles.tick 0

#タイマーを動かす
 scoreboard players add @s ch_harmonizer.complex_particles.tick 1

#テキストディスプレイの中身を書き換える
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run data modify entity @s text_opacity set value 255
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s text_opacity set value 229.5
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s text_opacity set value 204
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s text_opacity set value 178.5
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s text_opacity set value 153
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run data modify entity @s text_opacity set value 127.5
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run data modify entity @s text_opacity set value 102
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=8}] run data modify entity @s text_opacity set value 76.2
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run data modify entity @s text_opacity set value 51
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=10}] run data modify entity @s text_opacity set value 25.5
 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11..}] run kill @s