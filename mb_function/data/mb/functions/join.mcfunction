# 途中参加（コマンドブロックから function mb:join で実行）
# 対象：実行位置から3マス以内の red / blue のプレイヤー（Phase 2〜3 のときだけ）

# 前回のタグが残っていても大丈夫なようにリセット
tag @a remove join_target
execute if score mineboost phase matches 2..3 run tag @a[distance=..3,team=!ignore,team=!] add join_target

# tp・リス固定
tp @a[team=red,tag=join_target] @e[limit=1,name=red_spawn,type=armor_stand]
tp @a[team=blue,tag=join_target] @e[limit=1,name=blue_spawn,type=armor_stand]
execute as @a[tag=join_target] at @s run spawnpoint @s ~ ~ ~

# アイテム配布
clear @a[tag=join_target]
give @a[tag=join_target] minecraft:cooked_beef 64
give @a[tag=join_target] minecraft:iron_pickaxe{Unbreakable:true}

# ゲームモード
gamemode survival @a[tag=join_target]

# 後始末
tag @a remove join_target
