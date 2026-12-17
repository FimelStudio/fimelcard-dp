execute unless data storage abraca:public pending[0] run return 0
execute unless data storage abraca:public positions[0] run return 0
data modify storage abraca:public card set from storage abraca:public positions[0]
data modify storage abraca:public card merge from storage abraca:public pending[0]
function abraca:public/spawn with storage abraca:public card
data remove storage abraca:public pending[0]
data remove storage abraca:public positions[0]
function abraca:public/loop
