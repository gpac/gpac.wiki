[**HOME**](Home) » [**Build**](Build-Introduction) » MSYS/MinGW


The following is the guide to build GPAC on Windows using MSYS2 and the MinGW gcc toolchain. It is a bit clunky and will probably only work on x64 and without cross-compilation.

# Setting up

## MSYS

First install MSYS2 x86_64 version from https://www.msys2.org/.

After installation, launch the msys2 terminal and update the packages with 

```
pacman -Syuu
```

If it's a first install you will probably have to close the terminal, relaunch it and execute the pacman command again. 

## Toolchain

We need to install some development tools : 

```
pacman -S base-devel --needed
pacman -S vim git yasm mercurial subversion

pacman -S mingw-w64-x86_64-toolchain
pacman -R cmake
pacman -S mingw64/mingw-w64-x86_64-cmake
```

## Hacks

From this point on, every command needs to be run in the **`MSYS2 MinGW 64-bit`** terminal (and **not** in the `MSYS2 MSYS` terminal)

For the build scripts to run properly we need some small hacks for commands that don't have the correct name, etc.:

```
cp /mingw64/bin/ar /mingw64/bin/x86_64-w64-mingw32-ar
cp /mingw64/bin/ranlib /mingw64/bin/x86_64-w64-mingw32-ranlib

cat > /mingw64/bin/x86_64-w64-mingw32-windres << 'EOF'
#!/bin/sh
/mingw64/bin/windres "$@"
EOF
```

# Building GPAC

## Get the source

In a common directory, clone the two repos:

```
git clone https://github.com/gpac/gpac.git
git clone https://github.com/gpac/deps_mingw.git
```

To reiterate, from this point on every command needs to be run in the **`MSYS2 MinGW 64-bit`** terminal (and **not** in the `MSYS2 MSYS` terminal)

## Build the dependencies

In the deps_mingw directory start by getting the submodule. 

```
deps_mingw $  git submodule update --init 
```

And then launch the dependencies build script, point the first argument to the gpac source dir cloned before: 

```
deps_mingw $  ./buildAndCopy.sh ../gpac
```

...now go grab a cup of coffee, and after a while, hopefully, all the dependencies should be built and copied in the right place in the gpac directory. 

In the gpac dir, it should look something like this: 

```

```

You can pick and choose which dependency will be built by editing the file `deps_mingw/zenbuild/zen-gpacdeps.sh` and removing lines in the `gpacdeps_get_deps` function.

## Build GPAC

If the dependencies have built successfully, we can now build gpac. 

The following is a configure command that should work in this particular set up and tries to enable the most features, but you can tweak it to suit your needs and the dependencies you have actually built. 

```
gpac $ ./configure  --extra-ldflags=' -static-libstdc++ -static-libgcc ' --disable-lzma --use-zlib=local --enable-amr --enable-amr-nb-fixed --sdl-cfg=../deps_mingw/zenbuild/build/release/x86_64-w64-mingw32/bin
```

and then finally: 

```
gpac $ make -j4
```

The binaries will be in `gpac/bin/gcc/`, you can either `make install`, or adjust your `PATH` and `LD_LIBRARY_PATH` variables to use them for there. 
