GPAC supports streaming HEVC tiled DASH VR videos. In this page, you will find some helpful information to get started with this feature.

# How to generate streamable VR content 
 
# How to stream VR content 
Once the content is generated and stored, you can stream it using MP4Client. The only required argument is the url of the MPD file. In order to render only the viewport use #360LIVE right after the url. For example:
>m4pclient http://server:port/test.mpd

>m4pclient http://server:port/test.mpd#360LIVE

# Main Loop
The main loop to render the VR content is roughly as follows.


`gf_sc_render_frame`

	`gf_sc_draw_scene`

		`visual_draw_frame`

			`visual_3d_draw_frame`

				`visual_3d_setup`

				`visual_3d_setup_traversing_state`

				`visual_3d_setup_clipper`

				`visual_3d_init_shaders`

				`for each view`

					`visual_3d_draw_node // for root`

					`for each scenegraph`

						`gf_sc_traverse_subscene`

 