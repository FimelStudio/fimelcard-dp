execute if data entity @s data.decrypto.book_binding_version run return 0
execute unless score @s dc_form matches 1.. run function decrypto:input/new_book_token
# 仅兼容更新前正在填写的本轮草稿；每队接受一次，换轮/新局清除。
execute if score @s dc_state matches 2 run data modify entity @s data.decrypto.legacy_books set value {white:1b,black:1b}
execute if score @s dc_state matches 4 run data modify entity @s data.decrypto.legacy_books set value {black:1b}
data modify entity @s data.decrypto.book_binding_version set value 1b
