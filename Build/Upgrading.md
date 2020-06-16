[**HOME**](Home) » [**Build**](Build-Introduction) » Upgrading or Changing branch

If you are a git user and build gpac yourself, here are a few important things you should know:
- the build system will _ALWAYS_ use first system-wide include, then local-scope include directories
- you should always favour out-of-tree compilation


When upgrading your code base to a new version of GPAC, or when switching branches, unless you know exactly what you are doing, you should always:

- uninstall any previous version: 

`sudo make uninstall`

- clean all dependencies and obj files - this will remove any local build files (obj) and configuration file (config.mak, config.log ...) 

`make distclean`

- reconfigure 

`./configure` if building in source tree or  `SOMEPATH/configure` if building out of tree. 

- build

`make -j`


To avoid the issue of compiling against a previously installed version and uninstalling at each upgrade or branch switch, it is safer to:
-  not install on your system :p and modify your PATH 
- or use `sudo make lninstall` which will create symlinks in your default prefix directory (usually /usr/local) for all binaries and shared resources, but not of libgpac headers.

To avoid the issue of cleaning dependencies, it is safer to have one dedicated build directory for each branch you test:
-  `mkdir bin/master && cd bin/master && ../../configure && make -j`
-  `mkdir bin/otherbranch && cd bin/master && git checkout somebranch && ../../configure && make -j`

In this case, be aware that if you use `make lninstall`  you may need to run `make uninstall && make lninstall` whenever changing your build directory (uninstall to remove old symlinks, lninstall to set them to the new directory). 

