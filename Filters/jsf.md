
<br>
> [!WARNING]
> **GPAC's wiki has moved to [wiki.gpac.io](https://wiki.gpac.io/)**.
> 
> This github wiki will no longer be updated.
> 
> You can contribute to GPAC's documentation [here](https://github.com/gpac/wiki).
<br>


<!-- automatically generated - do not edit, patch gpac/applications/gpac/gpac.c -->

# JavaScript filter  
  
Register name used to load filter: __jsf__  
This filter may be automatically loaded during graph resolution.  
  
This filter runs a javascript file specified in [js](#js) defining a new JavaScript filter.  
    
For more information on how to use JS filters, please check https://wiki.gpac.io/jsfilter  
  

# Options    
  
<a id="js">__js__</a> (cstr):  location of script source  
<a id="*">__*__</a> (str):     any possible options defined for the script (see `gpac -hx jsf:js=$YOURSCRIPT` or `gpac -hx $YOURSCRIPT`)  
  
