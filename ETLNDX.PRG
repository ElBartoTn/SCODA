clea all
close data
set safe off
store "msfart" to dbf
store "numart" to key
store "msfart" to ndx
use &dbf
index on &key to &ndx
use
store "msfcli" to dbf
store "refc" to key
store "msfcli" to ndx
use &dbf
index on &key to &ndx
use
store "msffrn" to dbf
store "reff" to key
store "msffrn" to ndx
use &dbf
index on &key to &ndx
use
store "msfmvt" to dbf
store "numb" to key
store "msfmvt1" to ndx
use &dbf
index on &key to &ndx
use
store "msfmvt" to dbf
store "numb+str(lg,2)" to key
store "msfmvt" to ndx
use &dbf
index on &key to &ndx
use
store "ffact" to dbf
store "numbf" to key
store "fnfact" to ndx
use &dbf
index on &key to &ndx
use
store "ffact" to dbf
store "datef" to key
store "fdfact" to ndx
use &dbf
index on &key to &ndx
use
store "ffact" to dbf
store "cdclf" to key
store "fcfact" to ndx
use &dbf
index on &key to &ndx
use
store "fmact" to dbf
store "numbf+natdf" to key
store "fmact1" to ndx
use &dbf
index on &key to &ndx
use
store "fmact" to dbf
store "numbf+natdf+refrf" to key
store "fmact2" to ndx
use &dbf
index on &key to &ndx
use
store "favr" to dbf
store "numba" to key
store "favr1" to ndx
use &dbf
index on &key to &ndx
use
store "favr" to dbf
store "numbf" to key
store "favr2" to ndx
use &dbf
index on &key to &ndx
use
store "favr" to dbf
store "datea" to key
store "favr3" to ndx
use &dbf
index on &key to &ndx
use
store "vers" to dbf
store "numvers" to key
store "vers1" to ndx
use &dbf
index on &key to &ndx
use
store "vers" to dbf
store "datvers" to key
store "vers2" to ndx
use &dbf
index on &key to &ndx
use
store "vers" to dbf
store "numfact" to key
store "vers3" to ndx
use &dbf
index on &key to &ndx
use
store "favance" to dbf
store "refc" to key
store "favance1" to ndx
use &dbf
index on &key to &ndx
use
store "favance" to dbf
store "datv" to key
store "favance2" to ndx
use &dbf
index on &key to &ndx
use
**
*
