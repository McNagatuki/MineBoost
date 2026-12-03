# 範囲判定用タグのリセット
tag @a[tag=spawn_inside] remove spawn_inside

# 敵がリス周辺にいるか判定
execute if score mineboost phase matches 2..3 at @e[limit=1,name=red_spawn,type=armor_stand] run tag @a[team=blue,distance=..30] add spawn_inside
execute if score mineboost phase matches 2..3 at @e[limit=1,name=blue_spawn,type=armor_stand] run tag @a[team=red,distance=..30] add spawn_inside

# 盲目・弱体化
effect give @a[tag=spawn_inside] blindness 2 1
effect give @a[tag=spawn_inside] weakness 1 1

# ゲームモード変更対象を記録
tag @a[tag=spawn_inside,gamemode=survival] add spawn_protected

# アドベンチャーモードに変更
gamemode adventure @a[tag=spawn_inside,tag=spawn_protected,gamemode=survival]

# 範囲外に出たらサバイバルに戻す
gamemode survival @a[tag=spawn_protected,tag=!spawn_inside,gamemode=adventure]

# 管理用タグを解除
tag @a[tag=spawn_protected,tag=!spawn_inside] remove spawn_protected