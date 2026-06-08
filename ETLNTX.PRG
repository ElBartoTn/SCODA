clea all
close data
set safe off
**do color with "J"
use fmact
pack
use
@ 19,8 say "FMACT INDEX 2"
store "fmact" to dbf
store "numbf+natdf+refrf" to key
store "fmact2" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "FMACT INDEX 1"
store "fmact" to dbf
store "numbf+natdf" to key
store "fmact1" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "MSFART INDEX 1"
store "msfart" to dbf
store "numart" to key
store "msfart" to ntx
use &dbf
index on &key to &ntx
use
store "msfcli" to dbf
store "refc" to key
store "msfcli" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "MSFFRN INDEX 1"
store "msffrn" to dbf
store "reff" to key
store "msffrn" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "MSFMVT INDEX 1"
store "msfmvt" to dbf
store "numb" to key
store "msfmvt1" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "MSFMVT INDEX 2"
store "msfmvt" to dbf
store "numb+str(lg,2)" to key
store "msfmvt" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "FFACT INDEX 1"
store "ffact" to dbf
store "numbf" to key
store "fnfact" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "FFACT INDEX 2"
store "ffact" to dbf
store "datef" to key
store "fdfact" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "FFACT INDEX 3"
store "ffact" to dbf
store "cdclf" to key
store "fcfact" to ntx
use &dbf
index on &key to &ntx
use
******************
@ 19,8 say "FFACTP INDEX 1"
store "ffactp" to dbf
store "numbf" to key
store "fnfactp" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "FFACTP INDEX 2"
store "ffactp" to dbf
store "datef" to key
store "fdfactp" to ntx
use &dbf
index on &key to &ntx
use
@ 19,8 say "FFACTP INDEX 3"
store "ffactp" to dbf
store "cdclf" to key
store "fcfactp" to ntx
use &dbf
index on &key to &ntx
use
******************
************************
store "relcli" to dbf
store "nump" to key
store "relclin" to ntx
use &dbf
index on &key to &ntx
use
store "relcli" to dbf
store "datp" to key
store "relclid" to ntx
use &dbf
index on &key to &ntx
use
************************
store "favr" to dbf
store "numba" to key
store "favr1" to ntx
use &dbf
index on &key to &ntx
use
store "favr" to dbf
store "numbf" to key
store "favr2" to ntx
use &dbf
index on &key to &ntx
use
store "favr" to dbf
store "datea" to key
store "favr3" to ntx
use &dbf
index on &key to &ntx
use
store "vers" to dbf
store "numvers" to key
store "vers1" to ntx
use &dbf
index on &key to &ntx
use
store "vers" to dbf
store "datvers" to key
store "vers2" to ntx
use &dbf
index on &key to &ntx
use
store "vers" to dbf
store "numfact" to key
store "vers3" to ntx
use &dbf
index on &key to &ntx
use
store "favance" to dbf
store "refc" to key
store "favance1" to ntx
use &dbf
index on &key to &ntx
use
store "favance" to dbf
store "datv" to key
store "favance2" to ntx
use &dbf
index on &key to &ntx
use
**
*
