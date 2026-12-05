data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"fire_show","prompt_text":{"text":"火攻：请选择展示一张手牌；牌的花色会公开。","color":"yellow"},"accept":"sanguosha:fire/shown","reject":"sanguosha:fire/shown"}
function sanguosha:prompt/open
