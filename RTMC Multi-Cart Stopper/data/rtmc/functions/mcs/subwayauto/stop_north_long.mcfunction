execute as @e[distance=..2,type=minecart,limit=1,sort=nearest] run data merge entity @s {Motion:[0d,0d,0d]}
scoreboard players set @e[distance=..2,type=minecart,limit=1,sort=nearest] ftcarttimer 200
tag @e[distance=..2,type=minecart,limit=1,sort=nearest] add delay_mcs_north
tag @e[distance=..2,type=minecart,limit=1,sort=nearest] add sfx_ftmc
execute as @e[distance=..2,type=minecart,limit=1,sort=nearest] at @s positioned ~ ~ ~ run playsound minecraft:block.redstone_torch.burnout block @a ~ ~ ~ 1
execute as @e[distance=..2,type=minecart,limit=1,sort=nearest] at @s positioned ~ ~ ~ run function ftmc:subwayauto/play_rt_10s_dep_music
