# This function is executed from an advancement with minecraft:player_killed_entity trigger for all mobs
# It consolidates all tracker work for these origins

#say "DEBUG in kill_tracker"

# Immediately revoke the advancement to allow it to trigger again on the next kill
#say "DEBUG about to revoke"
advancement revoke @s only t_origins:kill_tracker

# Execute appropriate increment function if player has the appropriate origin
#say "DEBUG about to run werewolf evos"

execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:t_werewolf" } run function t_origins:werewolf/kill_evo1
execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:origins/t_werewolf" } run function t_origins:werewolf/kill_evo1

execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:t_werewolf_greater" } run function t_origins:werewolf/kill_evo2
execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:origins/t_werewolf_greater" } run function t_origins:werewolf/kill_evo2

execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:t_werewolf_alpha" } run function t_origins:werewolf/kill_evo3
execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:origins/t_werewolf_alpha" } run function t_origins:werewolf/kill_evo3


#say "DEBUG about to run vampire evos"

execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:t_vampire" } run function t_origins:vampire/kill_evo1
execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:origins/t_vampire" } run function t_origins:vampire/kill_evo1

execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:t_vampire_greater" } run function t_origins:vampire/kill_evo2
execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:origins/t_vampire_greater" } run function t_origins:vampire/kill_evo2

execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:t_vampire_ascended" } run function t_origins:vampire/kill_evo3
execute if data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:origins/t_vampire_ascended" } run function t_origins:vampire/kill_evo3


#say "DEBUG end kill_tracker"
