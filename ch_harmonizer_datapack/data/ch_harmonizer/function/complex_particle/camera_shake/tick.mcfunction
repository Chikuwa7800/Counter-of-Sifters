#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/camera_shake/tick
#||
#||    # function
#||        @ch_harmonizer:player_tick
#||
#|| ------ End ------ ||#
 #タイマーを動かす
  scoreboard players add @s ch_harmonizer.complex_particles.buff_absorb.count 1

 #テキストディスプレイの中身を書き換える
 execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=1}] run posteffect add @s ch_harmonizer:camera_shake/shake_0
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=2}] run posteffect remove @s ch_harmonizer:camera_shake/shake_0
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=2}] run posteffect add @s ch_harmonizer:camera_shake/shake_1
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=3}] run posteffect remove @s ch_harmonizer:camera_shake/shake_1
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=3}] run posteffect add @s ch_harmonizer:camera_shake/shake_2
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=4}] run posteffect remove @s ch_harmonizer:camera_shake/shake_2
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=4}] run posteffect add @s ch_harmonizer:camera_shake/shake_3
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=5}] run posteffect remove @s ch_harmonizer:camera_shake/shake_3
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=5}] run posteffect add @s ch_harmonizer:camera_shake/shake_4
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=6..}] run posteffect remove @s ch_harmonizer:camera_shake/shake_4
 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.buff_absorb.count=6..}] run tag @s remove ch_harmonizer.complex_particle.post_effect.camera_shake