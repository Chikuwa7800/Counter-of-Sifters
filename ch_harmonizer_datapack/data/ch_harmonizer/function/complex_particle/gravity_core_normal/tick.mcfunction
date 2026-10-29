#タイマー設定
  execute unless entity @s[scores={ch_harmonizer.complex_particles.tick=0..}] run scoreboard players set @s ch_harmonizer.complex_particles.tick 0

#タイマーを動かす
 scoreboard players add @s ch_harmonizer.complex_particles.tick 1

#テキストディスプレイの中身を書き換える
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run data modify entity @s transformation."scale" set value [2f,2f,2f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s transformation."scale" set value [1.9f,1.9f,1.9f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s transformation."scale" set value [1.8f,1.8f,1.8f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s transformation."scale" set value [1.7f,1.7f,1.7f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s transformation."scale" set value [1.6f,1.6f,1.6f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run data modify entity @s transformation."scale" set value [1.5f,1.5f,1.5f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run data modify entity @s transformation."scale" set value [1.4f,1.4f,1.4f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=8}] run data modify entity @s transformation."scale" set value [1.3f,1.3f,1.3f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run data modify entity @s transformation."scale" set value [1.2f,1.2f,1.2f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=10}] run data modify entity @s transformation."scale" set value [0.5f,0.5f,0.5f]
 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11..}] run kill @s