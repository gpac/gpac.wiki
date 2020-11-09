[**HOME**](Home) » [**HOWTOs**](howtos) » GPAC in Python


# Overview

We discuss here how to use [GPAC Filters](Filters) in Python. 

This GPAC Python API provides Python bindings to GPAC filter session. The design is closely inspired from the [JS FilterSession](jssession) API used in GPAC.
The GPAC Python API is [documented here](https://doxygen.gpac.io/group__pyapi__grp.html).

You can also have a look at the  [python scripts](https://github.com/gpac/testsuite/tree/filters/media/python) in the GPAC test suite.


__Warning__

GPAC Python bindings are only available starting from GPAC 1.1-DEV.

# Before you begin
   
The GPAC Python bindings are using [ctypes](https://docs.python.org/3/library/ctypes.html) for interfacing with libgpac filter session, while providing an object-oriented wrapper hiding all ctypes internals and GPAC C design.

You __must use__ the bindings that come along with your GPAC installation, otherwise ABI/API might mismatch, resulting in crashes.

The binding is called libgpac.py, and is by default available in GPAC share folder, for example `/usr/share/gpac/python`. It is hosted in GPAC [source tree](https://github.com/gpac/gpac/blob/master/share/python/libgpac.py).

The Python module handler is furthermore very likely not configured to look at this directory, and you will have to indicate where to look:

```
import sys
sys.path.append('/usr/share/gpac/python')
import libgpac
```

The GPAC python bindings will try to import [numpy](https://numpy.org/) by default to allow easy packet data access, but can run without it. Check everything is in place by printing GPAC version :


```
import sys
sys.path.append('/usr/share/gpac/python'
import libgpac as gpac

print("Welcome to GPAC Python !\nVersion: " + gpac.version)
```

Running this should print your current GPAC version.
 
# Tuning up GPAC

The first thing to to is to initialize libgpac. This is not done while importing the bindings in order to let the python script decides if it wants to enable mem tracking.

Initialize without memory tracking:
```
gpac.init(0)
```
Initialize with simple memory tracking:
```
gpac.init(1)
```
Initialize with memory and call stack tracking (quite slow):
```
gpac.init(2)
```


Before starting any filter session, you may also need to pass some global configuration options to GPAC:
```
opts = [];
#for example, blacklist some filters
opts.append("-blacklist=filters_you_do_not_want")
opts.append("-no-block"")
gpac.set_args(opts)
```

You can also pass the command line arguments so that you can specify GPAC core options at prompt:
```
gpac.set_args(sys.argv)
```

You may want to adjust the log tools and levels of GPAC:
```
gpac.set_logs("dash@info")
```


# Setting up filter sessions
## Simple sessions

To create a filter session, the simplest way is to use all defaults value, creating a single-threaded blocking session:

```
fs = gpac.FilterSession(0)
```

You can then add your filters as usual. 

Playback example:

```
f1 = fs.load_src("file.mp4")
f2 = fs.load("vout")
fs.run()
```

Remux example:

```
f1 = fs.load_src("file.mp4")
f2 = fs.load_dst("test.ts")
fs.run()
```

Once you are done, you must explicetly destroy the filter session and uninit libgpac to cleanup all resources. 

```
fs.delete()
gpac.close()
```

## Non-blocking sessions

A non-blocking session will need to be called on regular basis to process pending filter tasks. It is usefull if you need to do other tasks while the session is running and do not want to use callbacks from GPAC for that.

```
fs = gpac.FilterSession(gpac.GF_FS_FLAG_NO_MAIN_THREAD)
f1 = fs.load_src("file.mp4")
f2 = fs.load("vout")
while True:
	#do things

	#call session
	fs.run_step()

	#if last task, GPAC session is done
	if fs.last_task:
		break
```


## Callbacks in blocking sessions

Alternatively, you may run the session in blocking mode, but request for being called back once or on regular basis. This is achieved by posting tasks to the GPAC session scheduler. A task object shall provide an `execute` method to be called. The default `execute` method does nothing. You can either derive an object from the `FilterTask` class, or override the `execute` function of the created task:

```

#custom task callback 
#- returns -1: indicates the task is done, it will no longer get called and will be destroyed
#- returns >=0 (None handled as 0): indicates the task is still active and should be
#called again in the returned number of milliseconds
#
def my_exec(self):
	if (self.session.last_task):
		print("No more tasks, we are done")
		return -1
	print("In callback, nb filters: " + str(self.session.nb_filters))
	return 500

#create the custom task
task = gpac.FilterTask('testtask')
task.execute = types.MethodType(my_exec, task)
task.count=0
fs.post(task)

#run as usual
```
  
Tasks can be created at any time, either at the begining or in a callback function (e.g., another task).


# Linking filters

In order to link filters when desired, you must explicitly do this using `set_source` of the destination filter. For example, when inserting a reframer in a chain:

```
f_src = fs.load_src('source.mp4')
f_dst = fs.load_dst('remux.mp4')
f_reframe = fs.load('reframer')
f_dst.set_source(reframer)
```

You can specify the usual link filtering as an optional argument to set_source:
```
f_dst.set_source(reframer, "#PID=1")
```
This will instruct that the destination only accepts PIDs coming from the reframer filter, and with ID 1.


# Inspecting filters

You can query the number of input and output PIDs of a filter, its possible options, the source filter of an input PID, the destination filters of an output PID, ...

Please check the  [API documentation](https://doxygen.gpac.io/group__pyapi__grp.html) and refer to the [python scripts](https://github.com/gpac/testsuite/tree/filters/media/python) in the GPAC test suite.
