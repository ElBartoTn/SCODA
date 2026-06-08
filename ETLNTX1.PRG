clea all
close data
store "fmact" to dbf
store "numbf+natdf+refrf" to key
store "fmact2" to ntx
use &dbf
index on &key to &ntx
use
store "fmact" to dbf
store "numbf+natdf" to key
store "fmact1" to ntx
use &dbf
index on &key to &ntx
use
