#タイマー設定
  execute unless entity @s[scores={ch_harmonizer.complex_particles.tick=0..}] run scoreboard players set @s ch_harmonizer.complex_particles.tick 0

#タイマーを動かす
 scoreboard players add @s ch_harmonizer.complex_particles.tick 1

#テキストディスプレイの中身を書き換える
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s text_opacity set value 230
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s text_opacity set value 130
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s text_opacity set value 30
 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5..}] run kill @s