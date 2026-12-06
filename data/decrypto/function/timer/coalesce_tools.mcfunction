function decrypto:guess/bind
execute if score #guess_phase dc_ctx matches 5..8 run clear @s minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'timeout'}}]
