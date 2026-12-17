execute unless data storage decrypto:history pending[0] run return 0
data modify storage decrypto:history row.contents.extra append from storage decrypto:history pending[0]
data remove storage decrypto:history pending[0]
execute if data storage decrypto:history pending[0] run data modify storage decrypto:history row.contents.extra append value {text:"、",color:"gray"}
execute if data storage decrypto:history pending[0] run function decrypto:notes/history_items
