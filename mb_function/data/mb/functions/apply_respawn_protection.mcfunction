# 盲目・弱体化
effect give @a[tag=spawn_inside] blindness 2 1
effect give @a[tag=spawn_inside] weakness 1 1

# ゲームモード変更対象を記録
tag @a[tag=spawn_inside,gamemode=survival] add spawn_protected

# アドベンチャーモードに変更
gamemode adventure @a[tag=spawn_inside,tag=spawn_protected,gamemode=survival]

# 範囲外に出たらサバイバルに戻す
gamemode survival @a[tag=spawn_protected,tag=!spawn_inside,gamemode=adventure]