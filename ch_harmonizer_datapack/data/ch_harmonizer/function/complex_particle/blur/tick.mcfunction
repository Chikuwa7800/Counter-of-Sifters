 #タイマーを動かす
  scoreboard players add @s ch_harmonizer.complex_particles.tick 1

 #テキストディスプレイの中身を書き換える
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run posteffect remove @s ch_harmonizer:blur_1
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run posteffect add @s ch_harmonizer:blur_2
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run posteffect remove @s ch_harmonizer:blur_2
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run posteffect add @s ch_harmonizer:blur_3
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run posteffect remove @s ch_harmonizer:blur_3
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run posteffect add @s ch_harmonizer:blur_4
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run posteffect remove @s ch_harmonizer:blur_4
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run posteffect add @s ch_harmonizer:blur_5
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6..}] run posteffect remove @s ch_harmonizer:blur_5

 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6..}] run tag @s remove ch_harmonizer.complex_particle.post_effect.blur