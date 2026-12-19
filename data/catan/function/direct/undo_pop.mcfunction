$execute unless data entity @e[tag=ca.current,limit=1] data.ca_discard.p$(side)[-1] run return 0
$function catan:direct/undo_one with entity @e[tag=ca.current,limit=1] data.ca_discard.p$(side)[-1]
$data remove entity @e[tag=ca.current,limit=1] data.ca_discard.p$(side)[-1]
