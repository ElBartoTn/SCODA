set safe off
store "msfart" to dbf
store "numart" to key
store "msiart" to ndx
use &dbf
index on &key to &ndx
use
store "msfcli" to dbf
store "clie" to key
store "msicli" to ndx
use &dbf
index on &key to &ndx
use
store "msfcli" to dbf
store "refc" to key
store "msdcli" to ndx
use &dbf
index on &key to &ndx
use
**
*
