# タイマー
function mb:timer/setup
function mb:counter/setup

# ビーコン
function mb:beacon/setup

# チーム人数
function mb:count_team/setup

# ワールドボーダ
# function sgg:area/setup

# チーム作成
team add ignore
team add red
team add blue

team modify red color red
team modify blue color blue 
team modify red friendlyFire false
team modify blue friendlyFire false

# ゲーム用スコアボード
scoreboard objectives add phase dummy
scoreboard objectives add ticket dummy
scoreboard objectives add deaths deathCount
scoreboard objectives add winner dummy
scoreboard objectives add clear_timer dummy
scoreboard players set mineboost phase 0
scoreboard players set 赤チーム ticket 0
scoreboard players set 青チーム ticket 0
scoreboard players set @a deaths 0
scoreboard players set mineboost winner 0
scoreboard players set timer clear_timer 0

scoreboard objectives modify ticket displayname "チケット"
scoreboard objectives setdisplay sidebar ticket

# 高さ制限
# function sgg:height/setup

# ゲームルール
gamerule doDaylightCycle false
gamerule commandBlockOutput false
defaultgamemode adventure
# gamerule keepInventory true
