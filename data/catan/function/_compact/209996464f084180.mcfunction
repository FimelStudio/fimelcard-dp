# fimel:shared-v1
$execute if score #ht$(a) ca_ctx matches 0 if score #bank0 ca_ctx matches 1.. run function catan:engine/setup/give {resource:0,hex:$(a)}
$execute if score #ht$(a) ca_ctx matches 1 if score #bank1 ca_ctx matches 1.. run function catan:engine/setup/give {resource:1,hex:$(a)}
$execute if score #ht$(a) ca_ctx matches 2 if score #bank2 ca_ctx matches 1.. run function catan:engine/setup/give {resource:2,hex:$(a)}
$execute if score #ht$(a) ca_ctx matches 3 if score #bank3 ca_ctx matches 1.. run function catan:engine/setup/give {resource:3,hex:$(a)}
$execute if score #ht$(a) ca_ctx matches 4 if score #bank4 ca_ctx matches 1.. run function catan:engine/setup/give {resource:4,hex:$(a)}
$execute if score #ht$(b) ca_ctx matches 0 if score #bank0 ca_ctx matches 1.. run function catan:engine/setup/give {resource:0,hex:$(b)}
$execute if score #ht$(b) ca_ctx matches 1 if score #bank1 ca_ctx matches 1.. run function catan:engine/setup/give {resource:1,hex:$(b)}
$execute if score #ht$(b) ca_ctx matches 2 if score #bank2 ca_ctx matches 1.. run function catan:engine/setup/give {resource:2,hex:$(b)}
$execute if score #ht$(b) ca_ctx matches 3 if score #bank3 ca_ctx matches 1.. run function catan:engine/setup/give {resource:3,hex:$(b)}
$execute if score #ht$(b) ca_ctx matches 4 if score #bank4 ca_ctx matches 1.. run function catan:engine/setup/give {resource:4,hex:$(b)}
$execute if score #ht$(c) ca_ctx matches 0 if score #bank0 ca_ctx matches 1.. run function catan:engine/setup/give {resource:0,hex:$(c)}
$execute if score #ht$(c) ca_ctx matches 1 if score #bank1 ca_ctx matches 1.. run function catan:engine/setup/give {resource:1,hex:$(c)}
$execute if score #ht$(c) ca_ctx matches 2 if score #bank2 ca_ctx matches 1.. run function catan:engine/setup/give {resource:2,hex:$(c)}
$execute if score #ht$(c) ca_ctx matches 3 if score #bank3 ca_ctx matches 1.. run function catan:engine/setup/give {resource:3,hex:$(c)}
$execute if score #ht$(c) ca_ctx matches 4 if score #bank4 ca_ctx matches 1.. run function catan:engine/setup/give {resource:4,hex:$(c)}
