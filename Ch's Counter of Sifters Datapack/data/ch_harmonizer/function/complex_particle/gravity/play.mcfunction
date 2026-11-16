#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/gravity/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||
#|| ------ End ------ ||#
##重力エフェクト
 #召喚
  summon text_display ~ ~0.25 ~ {text:{text:"\uE001",font:"ch_harmonizer:sifters",color:white},Tags:["ch_harmonizer.complex_particle","ch_harmonizer.complex_particle.gravity"],default_background:false,billboard:"fixed",alignment:"center",text_opacity:0,background:16711680,brightness:{block:15,sky:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6.75f,1f,6.75f]},Rotation:[0,90]}
  summon text_display ~ ~0.25 ~ {text:{text:"\uE001",font:"ch_harmonizer:sifters",color:white},Tags:["ch_harmonizer.complex_particle","ch_harmonizer.complex_particle.gravity"],default_background:false,billboard:"fixed",alignment:"center",teleport_duration:1,interpolation_duration:1,text_opacity:0,background:16711680,brightness:{block:15,sky:15},transformation:{left_rotation:[0f,180f,0f,1f],right_rotation:[0f,180f,0f,1f],translation:[0f,0f,0f],scale:[6.75f,1f,6.75f]},Rotation:[0,-90]}
