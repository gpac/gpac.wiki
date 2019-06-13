[**HOME**](Home) » [**Filters**](Filters) » CENC decryptor
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# CENC decryptor  
  
Registry name used to load filter: __cdcrypt__  
  
The CENC decryptor supports decrypting CENC, ISMA and Adobe streams. It uses a configuration file for retrieving keys.  
The syntax is available at: https://gpac.wp.imt.fr/mp4box/encryption/common-encryption/  
The file can be set per PID using the property DecryptFile (highest priority), CryptFile (lower priority) or set at the filter level using [cfile](#cfile) (lowest priority).  
When the file is set per PID, the first `CrypTrack` with the same ID is used, otherwise the first `CrypTrack` is used.  
  

# Options    
  
<a id="cfile">__cfile__</a> (string, no default): crypt file location - see filter help  
  
