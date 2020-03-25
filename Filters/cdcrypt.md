[**HOME**](Home) » [**Filters**](Filters) » CENC decryptor
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# CENC decryptor  
  
Register name used to load filter: __cdcrypt__  
This filter may be automatically loaded during graph resolution.  
  
The CENC decryptor supports decrypting CENC, ISMA and Adobe streams. It uses a configuration file for retrieving keys.  
The syntax is available at https://wiki.gpac.io/Common-Encryption  
The file can be set per PID using the property `DecryptInfo` (highest priority), `CryptInfo` (lower priority) or set at the filter level using [cfile](#cfile) (lowest priority).  
When the file is set per PID, the first `CryptInfo` with the same ID is used, otherwise the first `CryptInfo` is used.  
  

# Options    
  
<a id="cfile">__cfile__</a> (str): crypt file location - see filter help  
  
