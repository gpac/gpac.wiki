[**HOME**](Home) » [**Filters**](Filters) » CENC  encryptor
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# CENC  encryptor  
  
Register name used to load filter: __cecrypt__  
  
The CENC encryptor supports CENC, ISMA and Adobe encryption. It uses a configuration file for declaring keys.  
The syntax is available at https://wiki.gpac.io/Common-Encryption  
The file can be set per PID using the property `CryptInfo`, or set at the filter option level.  
When the file is set per PID, the first `CryptInfo` with the same ID is used, otherwise the first `CryptInfo` is used.  
  

# Options    
  
<a id="cfile">__cfile__</a> (string):    crypt file location - see filter help  
  
