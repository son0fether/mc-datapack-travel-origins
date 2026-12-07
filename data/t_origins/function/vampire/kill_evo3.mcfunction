# This function is executed from an advancement with minecraft:player_killed_entity trigger for this mob
# That advancement needs to have announce_to_chat: false to avoid messages at each kill

#say "DEBUG in vampire kill_evo3"

# Safety check: exit early if player does not have the appropriate origin, should already be checked
# Skipped because origin can also be t_origins:origins/t_vampire_ascended, checked by caller
#say "DEBUG safety check of origin"
#execute unless data entity @s "neoforge:attachments"."neoorigins:origin_data"."origins"{ "neoorigins:origin": "t_origins:t_vampire_ascended" } run return fail

# Exit early if player already has advancement that would be granted
#say "DEBUG check advancement"
execute as @s[advancements={t_origins:vampire/kill_evo3=true}] run return fail

# Advance the scoreboard for tracking kills of this mob
# We could use the built-in minecraft:killed criteria,
# but those are updated after advancements are processed, and wouldn't be accurate here
scoreboard players add @s t_origins_vampire_victim 1

# Tell the player how many of that mob they have killed, and remind them of the target number
# Since this triggers on every kill, only announce every 10 kills
# https://www.reddit.com/r/MinecraftCommands/comments/1cvqx75/is_it_possible_to_do_execute_if_score_at_scores/
#say "DEBUG about to check modulo score"
scoreboard players set #temp t_origins_vampire_victim_div 10
scoreboard players operation #temp t_origins_vampire_victim = @s t_origins_vampire_victim
scoreboard players operation #temp t_origins_vampire_victim %= #temp t_origins_vampire_victim_div
execute if score #temp t_origins_vampire_victim matches 0 run tellraw @s [{"text":"You have defeated "},{"score":{"objective":"t_origins_vampire_victim","name":"@s"}},{"text":"/2000 victims. You are on your way to an Apex Vampire."}]

# If not at the target number, revoke the advancement that triggered this so that this will run again
# Not needed, this is now triggered by a separate tracker advancement
# execute unless score @s t_origins_vampire_victim matches 2000.. run advancement revoke @s only t_origins:vampire/kill_evo3

# If at the target number, tell the player that they got the advancement
# This makes up for announce_to_chat being false
#execute if score @s t_origins_vampire_victim matches 2000..

# Simpler: exit early now if not granting advancement
#say "DEBUG about to check total score"
execute unless score @s t_origins_vampire_victim matches 2000.. run return fail

#say "DEBUG about to grant advancement"
tellraw @s [{"text":"You've earned the Death in Crimson advancement for killing 2000 victims! Earn 'Star Trader', drain a bat, a bee, and the ender dragon, then sleep to become an Apex Vampire!"}]
advancement grant @s only t_origins:vampire/kill_evo3

#say "DEBUG end vampire kill_evo3"
