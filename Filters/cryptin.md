[**HOME**](Home) » [**Filters**](Filters) » CryptFile input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# CryptFile input  
  
Register name used to load filter: __cryptin__  
This filter is not checked during graph resolution and needs explicit loading.  
  
This filter dispatch raw blocks from encrypted files with AES 128 CBC in PKCS7 to clear input files  
  
The filter accepts URL with scheme `gcryp://URL`, where `URL` is the URL to decrypt.  
  
The filter can process http(s) and local file key URLs, and expects a full key (16 bytes) as result of resource fetching.  
The special URL `urn:gpac:keys:value:VALUE` can also be used, with `VALUE` containing the 16 bytes of the key in hexadecimal.  
  
  

# Options    
  
<a id="src">__src__</a> (cstr): location of source file  
<a id="fullfile">__fullfile__</a> (bool, default: _false_): reassemble full file before decryption  
  
