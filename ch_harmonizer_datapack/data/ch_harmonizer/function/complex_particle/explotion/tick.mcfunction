#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/explotion/tick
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
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run data modify entity @s transformation."scale" set value [1.7f,1.7f,1.7f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s text_opacity set value 229
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s transformation."scale" set value [1.8f,1.8f,1.8f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s text_opacity set value 204
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s transformation."scale" set value [2f,2f,2f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s text_opacity set value 178
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s transformation."scale" set value [2.2f,2.2f,2.2f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s text_opacity set value 153
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s transformation."scale" set value [2.4f,2.4f,2.4f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run data modify entity @s text_opacity set value 127
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run data modify entity @s transformation."scale" set value [2.5f,2.5f,2.5f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run data modify entity @s text_opacity set value 102
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=8}] run data modify entity @s text_opacity set value 76
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run data modify entity @s text_opacity set value 51
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=10}] run data modify entity @s text_opacity set value 25
 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11..}] run kill @s