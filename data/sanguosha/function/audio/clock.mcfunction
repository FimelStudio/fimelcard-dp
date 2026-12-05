execute store success score #music_clock_exists sgs_ctx run stopwatch query sanguosha:music 20
execute if score #music_clock_exists sgs_ctx matches 0 run stopwatch create sanguosha:music
