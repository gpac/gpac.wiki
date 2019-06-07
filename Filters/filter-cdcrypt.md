[**HOME**](Home) » [**Filters**](Filters) » CENC, ISMA and adobe decryptor
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# cdcrypt  
  
Description: CENC, ISMA and adobe decryptor  
  
The CENC/ISMA decryptor uses a configuration file for retrieving keys. The syntax is available at:  
https://gpac.wp.imt.fr/mp4box/encryption/common-encryption/  
The file can be set per PID using the property DecryptFile (highest priority), CryptFile (lower priority)  
or set at the filter option level (lowest priority).  
When the file set per PID, the first CrypTrack with the same ID is used, otherwise the first CrypTrack is used.  
  
Options (expert):  
__cfile__ (string):                         crypt file location - see filter help. No default.  
  
