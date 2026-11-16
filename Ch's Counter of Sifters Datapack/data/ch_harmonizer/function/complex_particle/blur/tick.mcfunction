#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/blur/tick
#||
#||    # function
#||        @ch_harmonizer:player_tick
#||
#|| ------ End ------ ||#
 #タイマーを動かす
  scoreboard players add @s ch_harmonizer.complex_particles.tick 1

 #テキストディスプレイの中身を書き換える
 execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_0
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_0
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_1
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_1
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_2
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_2
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_3
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=8}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_3
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=8}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_4
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_4
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_5
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=10}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_5
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=10}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_6
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_6
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_7
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=12}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_7
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=12}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_8
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=13}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_8
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=13}] run posteffect add @s ch_harmonizer:radical_center/radical_blur_9
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=14..}] run posteffect remove @s ch_harmonizer:radical_center/radical_blur_9

 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=14..}] run tag @s remove ch_harmonizer.complex_particle.post_effect.blur