[**HOME**](Home) » [**Filters**](Filters) » Probe source
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Probe source  
  
Register name used to load filter: __probe__  
This filter is not checked during graph resolution and needs explicit loading.  
  
The Probe filter is used by applications (typically `MP4Box`) to query demuxed pids available in a source chain.  
The filter does not produce any output nor feedback, it is up to the app developper to query input pids of the prober and take appropriated decisions.  
  
No options  
  
