[**HOME**](Home) » [**Filters**](Filters) » CENC  encryptor
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# cecrypt  
  
Description: CENC  encryptor  
  
The CENC encryptor supports CENC, ISAM and Adobe encryption. It uses a configuration file for declaring keys. The syntax is available at:  
https://gpac.wp.imt.fr/mp4box/encryption/common-encryption/  
The file can be set per PID using the property CryptFile, or set at the filter option level.  
When the file is set per PID, the first CrypTrack with the same ID is used, otherwise the first CrypTrack is used.  
  

# Options    
  
__cfile__ (string                            No default. ):    
	crypt file location - see filter help  
  
