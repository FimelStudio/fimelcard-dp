execute unless data storage ito:public pending[0] run return 0
execute unless data storage ito:public positions[0] run return 0
data modify storage ito:public card set from storage ito:public positions[0]
data modify storage ito:public card merge from storage ito:public pending[0]
function ito:public/spawn with storage ito:public card
data remove storage ito:public pending[0]
data remove storage ito:public positions[0]
function ito:public/loop
