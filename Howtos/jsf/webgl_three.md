[**HOME**](Home) » [**HOWTOs**](howtos) »  **JSFilters** » WebGL and Three.js


# Foreword

We discuss here how to use the [JavaScript Filter](jsf) WebGL along with Three.js in GPAC.

[Three.js](https://threejs.org/) is a powerfull JS library for 3D rendering, potentially using software renderer as a fallback. Software rendering is not supported, as Three.js requires Canvas2D for this, which is not available in GPAC.

_Note: you may try to write a Canvas2D polyfill based on GPAC [EVG](evg)._

We recommand reading the [WebGL HowTo](webgl) before anything else.

GPAC does not allow loading JS filters using remote scripts, so you will need to download the latest release of Three.js (this howto was tested with r130). We assume:
- your JS filter script is called `ex3D.js`
- your Three.js distribution is unzipped as "three" in the same directory as  `ex3D.js`

Launching the result is done using:
```
gpac ex3d.js vout
```

__WARNING The code examples below do not check for errors :)__


# Basic WebGL and Three setup
You need to import WebGL bindings and Three.js in your script:

```
import {WebGLContext} from 'webgl'
import * as THREE from 'three/src/Three.js'
```

You then create a WebGL context (in this example, on a texture but you can also use the primary display):

```
let width=1280;
let height=720;
let gl = new WebGLContext(width, height);
```

You can also pass a WebGLContextAttributes object to the constructor:

```
let gl = new WebGLContext(width, height, {depth: false});
```

We do not cover here how to setup the output PID of your filter, see the [WebGL HowTo](webgl).


Three.js requires a console object, which is not available in GPAC JS. Let's create one:

```

let console = {};
console.loglevel=0;
console._do_log = function() {
  var msg = '';
  for (let i=0; i<arguments.length; i++) {
    if (i) msg += ' ';
    msg += '' + arguments[i];
  }
  print(this.loglevel, msg);
  this.loglevel=0;
}
console.error = function() { this.loglevel = 3; this._do_log.apply(this, arguments); };
console.warn = function() { this.loglevel = 2; this._do_log.apply(this, arguments); };
console.log = function() { this.loglevel = -1; this._do_log.apply(this, arguments); };
console.info = function() { this.loglevel = 1; this._do_log.apply(this, arguments); };
console.debug = function() { this.loglevel = 0; this._do_log.apply(this, arguments); };
globalThis.console=console;
```
Note that we need to export the console object to `globalThis` for Three.js to see it.


As previously explained, GPAC WebGL does not run in a DOM context, there is no such thing as a canvas element. 
Luckily for us, Three.js can initialize a WebGL renderer from a pre-existing canvas object and GL context.
We just need to create a basic canvas object that Three.js can interact with, and load the WebGL renderer:

```
let fake_canvas={};
fake_canvas.style={};
fake_canvas.addEventListener = function(evt_name, callback, use_capture) { print('CanvasAddEventListener: ' + evt_name); };

renderer = new THREE.WebGLRenderer( {canvas: fake_canvas, context: gl, width: width, height: height } );
renderer.setSize(width, height);
print('Three.js init !');

```

Congratulations, you now have Three.js ready to go ! Let's define a simple scene, a cube and light:

```
let scene = new THREE.Scene();
let camera = new THREE.PerspectiveCamera(40, width / height, .5, 1000);
camera.position.set(3, 3, 3);
camera.lookAt(0, 0, 0);


const light = new THREE.DirectionalLight(0xFFFFFF, 1);
light.position.set(5, 10, 2);
scene.add(light);
scene.add(light.target);

let cube = new THREE.Mesh(
            new THREE.BoxGeometry(1, 1, 1),
            new THREE.MeshLambertMaterial({
                color: 0xFF0000
            }))

scene.add(cube);

``` 


We now need to render the scene. As GPAC WebGL runs outside of DOM, there is no `requestAnimationFrame` available. The rendering will happen in your filter process function.
Given that your filter is likely not the only one using the underlying OpenGL context, you will need to reset the state of the Three renderer before each draw call. 

The following shows animating the cube:

```
let cts=0
filter.process = function()
{
	if (filter.frame_pending) return GF_OK;
	//we MUST activate the context
	gl.activate(true);

	//let's rotate our cube
	cube.rotation.y = Math.PI * 2 * (cts%50)/50;  

	//we MUST reset Three.js renderer state
	renderer.state.reset();
	
	//and render
	renderer.render(scene, camera);
	
	//we are done, flush OpenGL pipeline and deactivate context
	gl.flush();
	gl.activate(false);

	//create packet from webgl framebuffer
	let opck = pid.new_packet(gl, () => { filter.frame_pending=false; } );
	this.frame_pending = true;
	opck.cts = cts;
	cts += 1;
	opck.send();
	return GF_OK;
}
```
And that's it !


The complete code for this example is [here](/examples/three/ex1.js).


# Using textures

In WebGL, textures are passed using `img`, `video` or `canvas` tags, which we don't have in GPAC. Three.js uses the DOM to load these elements with the desired source.

We'll need to:
- trick Three.js again, by creating a `document` object intercepting calls to element creation. 
- use EVG textures to pass the data to WebGL

Import EVG:
```
import * as evg from 'evg'
```

Create our texture loader:

```
let pending_images = [];

let document = {};
document.createElementNS = function(ns, tag)
{
  if (tag != 'img') return null;
  //create a texture, empty since we don't yet have the `src` attribute !
  let img = new evg.Texture();
  img.on_load = function() {};
  img.on_error = function() {};

  //setup addEventListener for this image
  img.addEventListener = function(evt_name, callback, use_capture) { 
      if (evt_name == "load") {
        img.on_load = callback;
      } 
      else if (evt_name == "error") {
        img.on_error = callback;
      } 
  };
  //setup removeEventListener for this image - we don't use it in this example
  img.removeEventListener = function(evt_name, callback, use_capture) {};

  //remember the image still to be loaded
  pending_images.push(img);
  return img;

}
globalThis.document=document;
```
So far, what we did is create an EVG texture instead of an `img` DOM element, so that any call to `gl.texImage2D`  made for that image is indeed passing an EVG texture.


We need to load the image once the `src` attribute is set. In this example this is "brute force", you will likely find more elegant ways for this.

```

function process_pending_images()
{

  for (let i=0; i<pending_images.length; i++) {
    let img = pending_images[i];
    if (typeof img.src !== 'string') continue;
    pending_images.splice(i, 1);
    i--;

    print('Image URL is ' + img.src);
    //load image into EVG texture - this assumes JPG or PNG only.
    img.load(img.src, true);
    if (img.on_load != null) {
	  //pass a dummy event
      img.on_load({});
    }
  }
}

```

_Note: that we pass `true` to `img.load` to indicate that the given path is relative to our script and not to the current working directory._

We can now setup texture loader as usual in Three.js:

```
const loader = new THREE.TextureLoader();

let cube = new THREE.Mesh(
            new THREE.BoxGeometry(1, 1, 1),
            new THREE.MeshBasicMaterial({
                map: loader.load('logo.jpg')
            }))

scene.add(cube);

```

The complete code for this example is [here](/examples/three/ex2.js).

You can expand this to create textures containing the result of an EVG canvas draw or of a video packet, as long as what you return is an object that is accepted by GPAC as a WebGL texture, as explained [here](https://doxygen.gpac.io/group__webgl__grp.html).


# Using Three.js loaders

Three.js model loaders rely on XmlHttpRequest to fetch data. You will need to import this:

```
import { XMLHttpRequest } from 'xhr'
globalThis.XMLHttpRequest = XMLHttpRequest;
```
Again, note that we need to export  to `globalThis` for Three.js to see the object.


You will also need to import the loader; in this example, we use the GLTF loader:

 
```
import {GLTFLoader} from 'three/examples/jsm/loaders/GLTFLoader.js';
```

Also not that some loaders will use the `self` object without checking for its presence, so let's prevent any type error here:

```
globalThis.self={};
```

Then we only need to load the model !

```
const gltfLoader = new GLTFLoader();

let scene_root=null;
gltfLoader.load('Cube.gltf', (gltf) => {
  scene_root = gltf.scene;
  scene.add(scene_root);
  print('GLTF loaded');
});
```

The complete code for this example is [here](/examples/three/ex3.js).
