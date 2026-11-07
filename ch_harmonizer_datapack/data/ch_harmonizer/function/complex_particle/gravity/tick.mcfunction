#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/gravity/tick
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
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run data modify entity @s text_opacity set value 30
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s text_opacity set value 230
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s text_opacity set value 180
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s text_opacity set value 255

  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1}] run data modify entity @s transformation."scale" set value [6.5f,6.5f,6.5f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=2}] run data modify entity @s transformation."scale" set value [6.25f,6.25f,6.25f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=3}] run data modify entity @s transformation."scale" set value [6f,6f,6f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=4}] run data modify entity @s transformation."scale" set value [5f,5f,5f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=5}] run data modify entity @s transformation."scale" set value [4f,4f,4f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6}] run data modify entity @s transformation."scale" set value [3f,3f,3f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=7}] run data modify entity @s transformation."scale" set value [2f,2f,2f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=8}] run data modify entity @s transformation."scale" set value [1.5f,1.5f,1.5f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run data modify entity @s transformation."scale" set value [0.75f,0.75f,0.75f]
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=10}] run data modify entity @s transformation."scale" set value [0.25f,0.25f,0.25f]

  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=9}] run data modify entity @s text_opacity set value 230
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=10}] run data modify entity @s text_opacity set value 130
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11}] run data modify entity @s text_opacity set value 30

 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11..}] run kill @s