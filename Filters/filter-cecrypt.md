[**HOME**](Home) » [**Filters**](Filters) » CENC and ISMA encryptor
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# cecrypt  
  
Description: CENC and ISMA encryptor  
  
The CENC/ISMA encryptor uses a configuration file for declaring keys. The syntax is available at:  
https://gpac.wp.imt.fr/mp4box/encryption/common-encryption/  
The file can be set per PID using the property CryptFile, or set at the filter option level.  
When the file is set per PID, the first CrypTrack with the same ID is used, otherwise the first CrypTrack is used.  
  
Options (expert):  
__cfile__ (string):                         crypt file location - see filter help. No default.  
  
