[**HOME**](Home) » [**Filters**](Filters) » CENC  encryptor
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# CENC  encryptor  
  
Register name used to load filter: __cecrypt__  
This filter is not checked during graph resolution and needs explicit loading.  
  
The CENC encryptor supports CENC, ISMA and Adobe encryption. It uses a DRM config file for declaring keys.  
The syntax is available at https://wiki.gpac.io/Common-Encryption  
The DRM config file can be set per PID using the property `CryptInfo`, or set at the filter level using [cfile](#cfile).  
When the DRM config file is set per PID, the first `CrypTrack` in the DRM config file with the same ID is used, otherwise the first `CrypTrack` is used.  
If no DRM config file is defined for a given PID, this PID will not be encrypted, or an error will be thrown if [allc](#allc) is specified.  
  
  

# Options    
  
<a id="cfile">__cfile__</a> (str): crypt file location - see filter help  
<a id="allc">__allc__</a> (str): throw error if no DRM config file is found for a PID - see filter help  
  
