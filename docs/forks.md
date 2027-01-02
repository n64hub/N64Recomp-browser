# The forks, one commit per change

Every web-support commit on the forks' `main`, by the label CLAUDE.md, the docs and the games' repos name it by: a
fork's Nth web commit (`plume-0003`) or its fork and short SHA (`rt64 c89ced0`). A line says what the commit does;
`git show <sha>` in the fork says why and what it measured. Where a row says more, the commit's message doesn't hold
it. CLAUDE.md, The forks, says how the forks are laid out; a change pushed to a fork gets its row here in the PR that
moves `forks.txt` onto it.

## Options off on a desktop build

Thirty-seven options are off on a desktop build, on with Emscripten, and settable natively, each by the commit that adds it:
`RT64_FLIPPED_RECT_HIGH_RES` (rt64 fe91344), `RT64_UNEVEN_FRAME_RATES` (rt64 179adb8), `RT64_GAME_FRAME_WORKLOADS` (rt64
bce5e11), `RT64_INTERPOLATE_CAMERA_EYE` (rt64 2c4230e),
`RT64_SCISSOR_INSIDE_FRAMEBUFFER` (rt64 cad03e4), `RT64_SKIP_COLLAPSED_MATCHES` (rt64 f6a01be),
`RT64_PARTIAL_SCREEN_PAIRS` (rt64 89abe33), `RT64_STRETCH_SCREEN_COVERS` (rt64 4550e10), `RT64_KEEP_THIN_RECTS` (rt64
04dc9cf, which Perfect Dark's desktop build turns on), `RT64_EXACT_PRIM_DEPTH` (rt64 c1000a7, c0d27e5),
`RT64_SKIP_CAMERA_CUTS` (rt64 b12ecad, which Mario Golf's desktop build turns on), `RT64_SKIP_PLACE_SWAPS` (rt64
eda3964, 8314128, 21ed4b9, 97d8455, c138024, which it turns on too), `RT64_INTERPOLATE_RECT_SCROLLS` (rt64 566092b,
c7a0ac4, 54e47fb, 2d2db0c, d798d28, a17b46a, 952d327, 1ac724a, 0571b69, 55cb360, c8742c7, 8868f0d,
55f42a3, e102336, 602dcd2, 9a1d37a, cf8bba7, ea78fc1, 12aa560, 84d36bd, 1d1a0ee, 3a0fdea,
53ce431, fbf407f, a75df38, 1a688aa, db68b9d, 28e2fca, 690a188, 7b31af4, fccca93, 547f3ed, bf04670, 97c5521, a14f6f1, a5f65cb, feafb9d, 7d2a331, 04b4dd1, 09fc5c7,
954f5a9, 850ed55, 73e28b1, 14f58c5, dbdbc66, 6789ffc, which it turns on
too, as Mario Party 2's desktop build does), `RT64_INTERPOLATE_SCISSORS` (rt64 2f23d96, dd060f9, which the Mario Party
Trinity's desktop build turns on),
`RT64_EXPAND_SCREEN_VERTICES` (rt64 91a3cca, e81b6e4, 1682468, which it turns on too), `RT64_INTERPOLATE_SCREEN_VERTICES`
(rt64 9ef2024, a86c053, ff78e32, which it turns on too), `RT64_TILE_COPY_TMEM_FALLBACK` (rt64 5e93849, which it turns on
too), `RT64_HASH_FILLED_FRAMEBUFFERS` (rt64 5e192d2, bf5c70d, 1ff931b, which Excitebike 64's desktop build turns on),
`RT64_REJ_WITHOUT_NEAR_CLIP` (rt64 19014a4, which it turns on too),
`RT64_MOVE_UNPAIRED_WITH_CAMERA` (rt64 7cec4af, e6c18c3, which it turns on too), `RT64_RECT_OWN_PIXEL_GRID` (rt64
f754c0d, 401c02e, a9ac524, which it turns on too), `RT64_FIX_LR_SPANNING_RECTS` (rt64 4843534),
`RT64_UPSCALED_RECT_LAST_TEXEL` (rt64 e504e65, 1d833b1, which it turns on too), `RT64_COPLANAR_OVERLAYS` (rt64
ed92d38, 1bb9cc0, 347020c, 9b3355b, which it turns on too), `RT64_PAIR_SCENES_BY_ID` (rt64 9ea5d17, which it turns
on too),
`RT64_DRAW_PAST_SIDES` (rt64 a015de0, 3c9ac88, which Mario Party 2's desktop build turns on),
`RT64_DROP_FOR_DRAWN_PRESENTS` (rt64 707ac48, which it turns on too),
`ULTRAMODERN_LIBULTRA_THREAD_STOP` (N64ModernRuntime 0df8334),
`ULTRAMODERN_HOLD_BLOCKED_MESSAGES` (N64ModernRuntime 66539ab), `ULTRAMODERN_LOADS_WAIT_FOR_DISPLAY_LISTS`
(N64ModernRuntime bf96a62), `ULTRAMODERN_RSP_TASKS_COPIED` (N64ModernRuntime 0ec6c51),
`ULTRAMODERN_SCREEN_UPDATE_AFTER_VI` (N64ModernRuntime c700131),
`ULTRAMODERN_VIS_WAIT_FOR_RENDERER` (N64ModernRuntime 05d95be), `ULTRAMODERN_YIELDS_END_QUEUED_GRAPHICS`
(N64ModernRuntime 684377c), `RECOMP_ROM_ARCHIVES` (N64ModernRuntime 6184b47, 6f9303d, which Rush 2049's desktop
build turns on), `RECOMPINPUT_SINGLE_PLAYER_UNTIL_ASSIGNED` (RecompFrontend bf01590) and
`RECOMPINPUT_RECONNECT_PLAYERS` (RecompFrontend 9fc3d68, on with `RECOMPINPUT_PADS_IN_ORDER` too).

Eight are off with Emscripten too, on only where a game turns them on: `RT64_DRAW_LINES` (rt64 73a58f0, 18066b5) and
`RT64_FILTER_BY_ALPHA` (rt64 11878b7, 18066b5), which Mario Party 3 turns on, `RT64_RDP_DECAL_TOLERANCE` (rt64
bbc5ba1) and `RT64_DROP_CPU_WRITTEN_FRAMEBUFFERS` (rt64 61a544e, ac925ce, fc37405), which Mario Party does,
`RT64_SLERP_CAMERA_ROTATION` (rt64 bfdb651), which Turok 2 does, `RT64_FLAT_DRAW_PARAMS` (rt64 5546928), which Mario
Party 2 and 3 do on the desktop, `RECOMPINPUT_FAST_FORWARD` (RecompFrontend
1381dee), which the three Mario Parties do, and `RECOMPINPUT_REWIND` (RecompFrontend 9306e4f), which they do on the
desktop.

CI and the pages build none of these for Windows, so an option a game's desktop build turns on meets Windows' headers
only in that game's Windows build, which is played before it lands. Those headers define `far` and `near` as nothing:
an identifier named either compiles there as no name (rt64 1d833b1 renames one).

## Every commit

```
N64ModernRuntime-0003  Emscripten: no live recompiler (mods off), RDRAM without a guard region, SDL window handle,
                       thread names
N64Recomp-0001         wasm: the FPU rounding mode kept per thread and applied by cvt.w/cvt.l (fesetround is a no-op)
plume-0001             WebGPU backend; WGSL from HLSL with dxc and naga; the examples build for the browser
plume-0002             plume_device_thread: any backend run on one thread for every caller (WebGPU's device is one
                       thread's)
plume-0003             WebGPU: waiting READBACK maps, texel buffers, rect clears, paced presents, push constants,
                       webgpu_checks
plume-0004             WebGPU for RT64: declared overrides only, per-stage bindings, unfilterable depth, word copies,
                       16-byte rows
plume-0006             WebGPU: buildInBackground pipelines built with createRenderPipelineAsync once a draw has used
                       their layout
rt64-0006              no Idle thread on Emscripten
rt64-0007              without descriptor indexing (WebGPU), a texture set per draw and TMEM in one buffer
rt64-0008              the shaders compile to WGSL (RT64_WGSL, on with Emscripten); WebGPU.hlsli says how
rt64-0009              the RSP compute shaders read their inputs from one buffer (RT64_PACKED_RSP_INPUTS): 8 storage
                       buffers a stage
rt64-0010              RT64 on WebGPU: builds with Emscripten, draws on the page's canvas from the WGSL blobs,
                       ubershaders only
rt64-0011              specialized shaders on WebGPU, built in the background while the ubershader draws
RecompFrontend-0003    Emscripten: recompui's shaders as WGSL, the canvas as RT64's window, a file picker on the page
RecompFrontend-0004    render to RAM an option of the render context (set_render_to_ram), on by default as in RT64
RecompFrontend-0005    Emscripten: no Mods, Exit or Quit, dropped files aren't mods, rumble through the Gamepad API
plume 1988176          the swap chain and menus in the browser's preferred canvas format (bgra8unorm on Windows)
rt64 e46bf19
RecompFrontend e6da1be
rt64 f443403           src/contrib/hlslpp is hlslpp-web (568fbc2): its wasm SIMD backend's wrong movehl, dot4, load3,
                       shifts fixed
N64Recomp 025cab9      funcs.h declares every function the recompiled C calls (wasm traps an undeclared call)
N64Recomp 8eb7338      recomp_trigger_event declared for a patches library's own events
N64Recomp 9eb59c4      a patch's call to a reimplemented, ignored or renamed function goes to <name>_recomp
every fork             upstream merged in at the commits Zelda64Recomp's `recomp-frontend` branch pins: the runtime's
                       recomp::start takes a recomp::Configuration, with a MessageQueueControl (defaults as before)
plume ba97511          the display's rate timed from the browser's animation frames (displayTiming), so Display
rt64 d92a792           interpolates on a page
rt64 551f33e           the RSP's vertex Z test picks its multisampled shader only for a sample count above 1
plume 9c69058          backgroundPipelineBuilds, false in Firefox: there every draw uses the ubershader
rt64 fcc6fe4
rt64 0fa77cf           file_to_c, run in node at build time, linked at -O1 whatever the build's level
plume f6d48d3          backgroundPipelineBuilds false on an Intel adapter too, and no spec constant WGSL at setup
rt64 524a570           without it
N64Recomp 8038212      a tail call written RECOMP_TAIL_CALL, a forced return_call with -mtail-call (Conker overflowed
                       the stack)
rt64 9e37a5b           a pass's color and depth targets grown until every pair matches (WebGPU dropped mismatched
                       passes)
rt64 25a65b7           RasterPS on WebGPU without the slot switch around the texel's address or the linear samplers
rt64 0034023           prebuilt shaders: a game's RT64_PREBUILT_SHADER_LIST specialized at build time; ?record-shaders
plume 90bb27d          background pipeline builds on an Intel adapter after all (f6d48d3 reverted)
rt64 ada5231
N64Recomp 9aabea3      a jump table outside its function's section read from the section that holds it (GoldenEye)
N64Recomp ec0748e      a function the config renames is renamed in a patch's calls to it too (GoldenEye's strtol)
rt64 bfe07cb           the prebuilt shaders built in every browser and on every adapter, each also without dual-source
                       blending
rt64 e839610           the game waits only for prebuilt shaders above the list's "background" line; one thread builds
                       the rest
rt64 de43acc           prebuilt shaders the game waits for built largest first, one in flight a core, progress by WGSL
                       size
rt64 a01b00f           the prebuilt shaders run through spirv-opt -O between re-spirv and naga (a RasterPS ~45% smaller)
rt64 7910126           a shader rebuilt when an .hlsli or shared header it includes changes (dxc's depfile, with
                       Ninja and Makefiles): an incremental build kept the old WGSL, and Conker's page failed with it
rt64 657c222           the prebuilt list in sections, a shader it missed learned for the next visit, one build per
                       pipeline
plume 0ddac9b          at most 2 presents in flight on WebGPU (presentWait), RT64 skipping those the GPU falls behind on
rt64 b8bdd0d
rt64 b47ed32           a shader the list missed reported in Firefox too, which builds none during play
plume 4f0a97e          an empty submission once a millisecond while a readback or a present waits (Firefox's 100 ms
rt64 d070e5c           poll)
plume 94a4795          setBindGroup's dynamic offsets copied out of a heap past 2 GB, which Firefox refuses
rt64 c3d781a
rt64 73e9ca0           render to RAM's copy a display list late for a game that opts in (renderToRAMLate,
RecompFrontend 06468f9 set_render_to_ram_late)
rt64 e8e162e           frames paced evenly on WebGPU while the GPU falls behind (2 dropped presents in a second)
plume 01a7bac          the display's rate from the shortest quarter of the animation frame intervals, not their median
rt64 f0e6217
rt64 cb75c5c           render to RAM's late copy converted outside RDRAM and written a word at a time, each only if
                       it still holds what it held when the list ended: a hash check and then a copy and a byte swap
                       in place overwrote what the CPU wrote meanwhile (Conker writes to a framebuffer with a pending
                       copy in every chapter, 30 of 89 times while it landed); each write is reported, not the first
rt64 950188f           where pipelines build in the background (Chrome), the whole prebuilt list built behind the game
plume 6949a48          a delete through plume_device_thread waits for the command lists that had recorded something
rt64 6790eaa
rt64 918deb3           a reload of the replacement directories waits for the texture upload thread's batch
rt64 c6cf6c4           a per-draw texture's slot in a GPUTile field of its own (drawSlot), so a shader without LOD reads
                       one
rt64 6734747, 0fda089  presents paced only while one in ten or more is dropped over 2 s, 4 at least; the console says so
rt64 b52d78f           a shader the prebuilt list missed built before the next frame, the game waiting, where nothing is
                       built behind the game (Firefox), not drawn with the ubershader for the rest of the visit
plume 16e608a          the display's rate from the period that explains the most animation frames (Firefox's extra
rt64 07d608e           callbacks)
plume 97f4e64          bind groups kept by their layout and what they bind (a serial per handle), the 4096 last used:
                       a browser frees one only when JavaScript collects it, and RT64's sets rewritten every frame made
                       4,000-14,000 a second in Conker's Windy (checkpoint 33), where Firefox lost the device ("Out of
                       Memory", wgpu's D3D12 descriptor heap) whenever they outran a collection; 99% repeated one
                       made in the last 2 s, and the scene makes 40-400 a second now
rt64 53f8e55           CPU hot paths, on every build (the same hashes and matches): a TMEM hash in one XXH3 call, the
                       palette indices it uses as byte flags, frame matching in sorted vectors, not multimaps and sets;
                       on Rush 2049's headless page a list's send_dl took 4.76-4.81 ms median against 5.39-5.58
                       without (title and attract races, Chrome 155 headless, RTX 2070, a busy host, two runs each
                       interleaved), the whole browser's CPU the same within the noise (210-219 s in 100 s)
rt64 fe91344           RT64_FLIPPED_RECT_HIGH_RES: a high-res replacement on a backwards rect sampled on the RDP's texel
N64ModernRuntime       ULTRAMODERN_LIBULTRA_THREAD_STOP: osStopThread/osStartThread on another thread as libultra does
0df8334, f0e0884       them
rt64 58fc4e4           presents paced only on drops over a whole 2 s, and never for a game at about the display's rate
rt64 9ed449d           pacing's count started again a second after a prebuilt shader wait
N64ModernRuntime       OSThread's context pointer past libultra's thprof (0x1C) on a 32-bit host (Banjo-Tooie writes
2e6aa0a                thprof)
RecompFrontend 75fe596 the dummy workload (before a game starts) not copied to RDRAM on a page
plume 90ef8e5          ?present-stats and ?presents-in-flight=<1-8> in the page's query, to see what holds presents back
rt64 f34b19c
rt64 8bea892           tile copies reused from one display list to the next, on every build (Banjo-Tooie's page leaked)
rt64 7734fe4           native builds only: per-draw texture SPIR-V too, picked on Vulkan without descriptor indexing
rt64 b052049           on WebGPU a pixel shader that picks its slot per pixel (mip LOD) finds every tap's texel first
                       and loads them in one switch over the draw's slots, not a switch a tap: GoldenEye's largest
                       224 → 185 KB of WGSL, its list 19.0 → 16.3 MB, Firefox's waits for its boot and Dam a fifth
                       and nearly a third shorter
rt64 ee2dd6a           where pipelines build behind the game (Chrome), the boot's threads build section 1 too
plume 009957c          while the presents-in-flight cap holds presents, one more (up to 4) tried every 2 s, kept if
rt64 2306d25           presents rise
plume 6949d22          fewer and cheaper WebGPU calls on the page's thread for each draw: 94a4795's copy of the offsets
rt64 bf509dd           in Firefox only (in Chrome it took ~1.4 us a call against 0.13, a new array each), bind group
                       keys as bytes, not snprintf's text, and a pass given only the state that changed since its last
                       draw: with the page's thread slowed 3 times (Chrome's CPU throttling, a stand-in for a laptop's
                       CPU), Conker's page presented 54-58 a second in Chrome 155, where it had presented 36-44
plume 3c23b44          009957c's try only from a steady window (no gap over 100 ms, presents held over 10% of it)
rt64 57c0fed
plume 81344f5          a READBACK buffer's isMapReady() and map() through plume_device_thread don't wait behind its
                       queue
plume ba93421          a swap chain's needsResize() and getRefreshRate() likewise, published at each present
rt64 a5bc25d
rt64 29f50e6           the prebuilt shaders' phi variables (naga's `var phi_<n>_` in a function) moved to module scope as
                       var<private>: Chrome parses a module on the thread that takes the page's presents, a 180 KB
                       RasterPS in 100-120 ms, ~30 after; Pilotwings 64's page, while its list built behind the game in
                       Chrome 155, 17-19 frame gaps over 100 ms → 4 on a quiet host, Firefox's waits no longer
rt64 f01c3a6           with Emscripten a workload's draw buffers bound as a zeroed buffer until it makes its own
rt64 008f380           on WebGPU a mip LOD pixel shader samples its levels and tiles in loops it keeps; spirv-opt alone
plume 904b26c          ?uncapped: the display reported at 360 Hz, 4 presents in flight, RT64 interpolating to it unpaced
rt64 e408ed4
plume 7a7e3bc          the canvas's buffer takes a new size only in the present that draws at it
plume 3238ba3          through plume_device_thread a READBACK buffer's map() asks at most once a millisecond (it asked as
plume f2863d8          fast as the page's thread answered, each answer Dawn commands for Chrome's GPU process), and
rt64 730e980           createTexture() and an upload buffer's map() after its first don't wait for the page's thread
                       (RT64 makes two textures for each the game loads, ~570 in 100 ms at Pilotwings 64's screen
                       changes, and maps ~1,700 upload buffers a second): calls waiting for it 252 → 53 per 100 ms,
                       the browser's CPU 1.95 → 1.79 cores (Pilotwings 64, Chrome 155 headless, a quiet host); in
                       Firefox 158 1.09-1.12 → 0.86-0.87, its shader waits as long (16.8-17.7 s against 15.8-21.8)
plume 54b3be7          where pipelines build in the background (Chrome), one made without buildInBackground is built
                       with createRenderPipelineAsync too once a draw resolves its layout, and stays ready at once: RT64's
                       ubershader pipelines (a depth and coverage state each) were each built in line on the GPU process's
                       main thread the first time a draw used its state, and Ocarina of Time's title, a third state 25 s
                       after the boot, held the page's presents 0.96 s (longest gap 172 ms after, Chrome 155 headless)
rt64 9e6830d, c89ced0  on a page each interpolated frame's present takes the slot one period after the last one's, not
                       the moment that one went out (a present a period late or more starts the slots again): the
                       sleep's late wake-ups and wait()'s trip to the page's thread were added to every period, so
                       the pages of games below the display's rate presented 51-55 a second on a laptop's Intel UHD,
                       where games at its rate, which never sleep there, presented 60 (Chrome's 55.6 on a desktop is
                       its frames with no display, docs/playing.md). Banjo with the page's thread kept ~65% busy (headless Chrome 155): 57.6-57.7 → 60.0; plain,
                       Firefox 158 58.0-59.3 → 60.0, headed Chrome 59.4 → 59.8 (RTX 2070, a busy host). c89ced0 set
                       it in the sleep, off the line Conker's and DKR-R's own rt64 patches add beside
rt64 254dee3           a framebuffer the CPU changed counted on the CPU, not by a GPU readback (Pilotwings 64's screen
                       changes)
plume cabe1ac          where a timed wait on a page's thread ends late (Firefox on Windows: on the system timer's 15.6
rt64 2e93be2           ms tick; plume_web_waits.h judges it), the waits a page's speed hangs on are woken or
N64ModernRuntime       spun, not timed: plume_device_thread answers a READBACK buffer's waiters when its data arrives
1f46855                (in every browser) and a waiter spins out its millisecond, RT64's present thread waits for the
                       animation frame nearest a present's slot instead of sleeping 100 us at a time, and the runtime's
                       timer thread polls for a timer less than 2 ms away (a farther one waits on a timer as before:
                       polling up to a tick before each cost the browser ~0.6 cores under the stand-in with Banjo's
                       page, for no more presents); Conker's page under a stand-in for the tick
                       (tools/timer_tick.c, Firefox 158, RTX 2070) 27.0 → 57.8 presents a second, where a laptop drew
                       25-29; Chrome 155 the same within the noise (55.3-56.0 either way), its browser within 0.1 core
N64ModernRuntime       on a page read_file reads in 4 MB pieces, not through an ifstream's ~1 KB proxied reads
b79d63b
RecompFrontend 7bbaa3c on a page the file picker and its callback (the ROM's copy, hash and write) run on a thread of their
                       own, not the launcher's drawing thread, and persistent_home.js stores a file of 1 MB or more from a
                       worker (IndexedDB's put serialized 64 MB in ~120 ms on the page's thread): the launcher's present
                       gaps at Load ROM, Conker 598-672 ms and Banjo 224 from Pages, none over 100 ms in headless Chrome
                       155 (3840x2000 uncapped, a quiet host); Firefox's left are its own pauses, with no ROM too
rt64 179adb8           RT64_OFFSCREEN_WORKLOADS and RT64_UNEVEN_FRAME_RATES: Jet Force Gemini's page interpolates
plume db27484          a prebuilt decal draws in the pass that writes depth (depth32float-stencil8, where the adapter has
rt64 0560318           it), its depth bounds drawn twice through the stencil, not in a pass of its own: Banjo-Tooie's
                       58.2 passes a present 4.7, Firefox 158 uncapped 117-121 → 189-206
plume 795cadf, 2950009 on WebGPU the ubershader's pipelines built behind the launcher; a build matching one in flight
rt64 977ddca           waits for it
rt64 85a6ad5           on WebGPU the spec constant shaders are the flat pair (the shading mode is a spec constant), and
                       RasterPS for the browser keeps the ubershader's loops (SPEC_CONSTANT_LOOPS), 250 KB of WGSL for
                       two of 670: Chrome's GPU main thread parsed them before the launcher's first presents, GoldenEye's
                       held 1643-1814 → 427-451 ms, Donkey Kong 64's 1092-1235 → under 100 (docs/findings.md, The
                       launcher), and a page's wasm is 4.4 MB smaller
plume 2746484,         on WebGPU setup returns once its warm-up is submitted, and the first present waits until the GPU
rt64 ba24420           process has done everything asked of the device before it: the modules and the pipelines setup
                       asks for, built in line in Chrome, no longer hold the launcher after its first frames (GoldenEye
                       403-450 ms → none over 100 in Chrome, 144-196 → none in Firefox; docs/findings.md, The launcher)
RecompFrontend cfd443b on a page the menus' upload buffers unmapped with the bytes the CPU wrote: plume's WebGPU unmap()
                       copies the whole buffer otherwise (writeBuffer), recompui's 1 MB upload buffer at every present
                       (98% of the launcher's bytes) and its image copy buffer, as large as the largest image yet (94 MB
                       for Banjo's 4037x4000 background), again at every later image. Banjo's launcher, 3840x2000
                       uncapped, a quiet host: Firefox 158 338-342 → 22-38 MB/s written, 292-297 → 329-348 presents a
                       second, the gap as it loads its images (ten whole copies of 64-72 ms) 251-298 → 87-138 ms;
                       headless Chrome 155 396 → 18 MB/s, at the uncapped ceiling either way
N64ModernRuntime       ULTRAMODERN_HOLD_BLOCKED_MESSAGES: an external message sent to a full queue and to be sent again
66539ab, 39fa01e,      waits in a list of its own, tried first at the next OS call or idle wait, not put back into the
ed4a797, f8e03f5       queue the idle thread took it from again at once and spun on (~12 million times a second) while
                       the messages behind it waited for a game thread's OS call. Jet Force Gemini leaves a controller
                       message blocked for good, and with its RSP completion sent before its frame is drawn its RDP
                       completion waited for the next retrace: 4-6 retraces a game frame, 2 with the list (headless
                       Chrome 155 uncapped, 3840x2000, its plan: 31,926 sound frames short → 0)
rt64 4cced71           a draw's texture marked used when the state prepares its workload, on every build: the state
                       evicts up to WORKLOAD_QUEUE_SIZE workloads ahead of the one drawn, so a texture drawn again
                       after its maximum age went while a queued draw still used it, which read slot 0, another
                       texture (a menu letter of Rush 2049 flickering to a piece of another font). Rush 2049 carried
                       it as runtime-patches/rt64-0007, which its pin moving onto this drops, or it no longer applies
rt64 8a2c6a7           interpolated frames take turns in 8 color targets (InterpolatedTargetSlots), a frame past them
                       waiting for the one drawn into its target to be presented: RT64 keeps a target per display frame
                       of a game frame and never frees one, so a page held as many as its slowest game frame took
                       display frames. GoldenEye's are 5702x2970 (68 MB) at 3840x2000, and uncapped (360 Hz) in Dam at
                       ~8 fps it kept 42, 2.8 GB, until Firefox's WebGPU device ran out of memory on an 8 GB GPU
rt64 f262d56, 2a249b3  ?present-stats prints a line at each present the present thread drops (the next already queued
                       behind it, what pace() counts): how long it waited, and each game frame's time since the thread
                       last waited, split into waiting for the workload, for the interpolated frame, the draw, the
                       sleeps to the slots (and how far past them they woke), wait() and the present() calls
plume abb5006,         in Firefox, which calls onSubmittedWorkDone back only when it next looks for finished work (after
rt64 58aff42           a submission, or on its own timer, ~50 ms), an empty submission 1 ms after a present and then
                       every 2-4 ms while any present is in flight: each present's callback came back at the next
                       frame's submission, about a frame late, which present-stats' done delay and the adaptive
                       presents-in-flight cap read as GPU time (a laptop's Intel UHD: 18.5 → 5.1 ms at 60 a second)
plume bf417cf,         behind the device thread a present's wait() blocks on the present thread, on a futex the done
rt64 0c5ba5d           callbacks wake (RenderSwapChain::waitOnCaller()), counting presents queued for the device thread
                       as in flight; it was a loop of trips to the page's thread with a 1 ms sleep between two, 33-38
                       ms a game frame in Firefox on a laptop's screen, which paced Banjo-Kazooie to 30
N64ModernRuntime       where a timed wait ends late (Firefox on Windows), the VI thread ends its wait on the first
b81df43, 30c60e5,      animation frame less than half a VI before the VI's time, not on the tick after it: VIs came
6456ba6                15.6 or 31.2 ms apart, RT64 read GoldenEye's frames as a game at 30 ~5 times a second and made
                       two presents of each, and the page presented 63-64 a second on a 60 Hz display. Under the
                       stand-in for the tick (Firefox 158, 60 Hz): VIs 58-60 → 60.0, presents 63.4 → 60.0, sound frames
                       short 47,296 → 0, the browser 1.71 → 1.28 cores. Its code sits apart from vi_thread_func,
                       off the lines a recomp's own patch to the VI thread changes (Conker's, DKR-R's, Rush 2049's)
plume da273ff,         the device made with the adapter's maxTextureDimension2D (16384 on most), not WebGPU's 8192,
rt64 e5ee82d           and on Emscripten RT64's clamp on a render target, tile copy and reinterpreted tile
                       (RenderTarget::MaxDimension, D3D12's 16384) the device's limit: a target past 8192 failed
                       validation with every pass drawn on it (Mario Kart 64 at 7000x1201: an 8394x1440 target)
plume 827a073,         a texture set on a read-write texture slot with no view binds a view of its first mip level
rt64 e83ea6e           and every array slice, as D3D12's null UAV desc does, not its default view of every level:
                       WebGPU binds one level as a storage texture, so a texture with mipmaps bound that way failed
                       the bind group, its pass and the submit (Rush 2's texture cache decoding into its generated
                       mipmaps: every upload failed and races drew black)
N64ModernRuntime       a page saves only the settings and bindings its player changed: an option or input left at its
d98135e,               default follows the default of the build that reads the file. Every option was saved at the
RecompFrontend         first boot and every input whenever the Controls tab closed, so a default an update changed
3993399                (GoldenEye's Mouse Sensitivity of 50 over RecompFrontend's 0) never reached a
                       player who had played the page before. An option the file leaves out takes its default before
                       an option's own parser sees it (the Graphics tab's downsampling would throw). A config saved
                       before it still holds every option: GoldenEye64Recomp-web moves its old 0 to 50 itself
RecompFrontend 2114cc6 on a page mouse motion reaches nothing while relative mode is on and the browser holds no pointer
                       lock, and a lock the browser ended itself (Esc, which never reaches the page, or the page losing
                       focus) opens the menu as Esc does natively: Emscripten's SDL kept relative mode on and sent the
                       cursor's position on the canvas as motion, so GoldenEye's mouse look turned at once by however
                       far that was from the last locked one, and the menu opened only at a second Esc
N64ModernRuntime       ULTRAMODERN_LOADS_WAIT_FOR_DISPLAY_LISTS: RT64's interpreter marks the RDRAM it reads each
bf96a62,               display list's commands from (256-byte units) in an array ultramodern owns, RecompFrontend's glue
rt64 02f0a7c,          hands it and counts the lists read, librecomp the ones sent, and a PI DMA from ROM onto commands
RecompFrontend         one of the last 8 lists read ran waits (at most 2 s) until RT64 has read every list sent before
ab544ca                it, as a console's RSP has long before a load lands; a load anywhere else goes at once. Mario
                       Kart 64 loads its title screen's textures over its logos' model the frame after their last list;
                       on a laptop's integrated GPU RT64's thread, a frame or more behind, read that list after the
                       load, took texture words for commands (color images 1792-3072 wide) and the page trapped in
                       free(). Every load waiting cost 3.4% of the sound frames there (docs/findings.md, Memory)
plume 77e521e,         timedWaitsEndLate() (plume_web_waits.h) answers false in a build without threads, so plume's
rt64 be95c2c           examples and plume_webgpu_checks build without -pthread again: sleepUntil() called it there
                       and the build stopped at an undeclared identifier. Pages build with -pthread, unchanged
rt64 cf8beb9,          RT64_RENDER_INDEX_BY_INSTANCE (rt64_raster_params.h, a WGSL build): a raster draw's index is its
plume 84b785f          first instance, which RasterVS reads as instance_index and hands RasterPS and the dither noise
                       as a flat varying, and renderIndex stays 0; a render pass binds a push constants block it has
                       bound already once, with no slot of the ring. renderIndex changed every draw, so each draw cost
                       the page's thread a setBindGroup and 256 bytes of writeBuffer (Banjo-Tooie throttled in Chrome:
                       ~1,710 a present). setBindGroup a draw 1.70 to 0.93 on Banjo-Tooie and 1.65 to 0.65 on
                       Banjo-Kazooie, which throttled 6 times in Chrome presents 52 a second, from 41-45
                       (docs/findings.md, A page's thread in Chrome, throttled)
plume 08f9327,         a hidden page (a tab behind another, minimized: document.hidden) presents nothing, and RT64's
rt64 52ec88f           pacing counts no presents while it is hidden or for a second after: a swap chain says so
                       (isHidden()), and plume holds no present to its cap then. In a hidden tab Chrome calls
                       onSubmittedWorkDone back late, at times by seconds, and the present thread's wait() held the
                       game: Mario Kart 64's and Star Fox 64's sound broke up while hidden, and their dropped presents
                       read as the GPU falling behind (Mario Kart 64 on a 240 Hz display: 114 presents a second, then
                       60 for 80 s after the tab came back). docs/findings.md, A page in a hidden tab
rt64 5249040, e696b69  the workload thread reads no GPU profiler timestamps on Emscripten: WebGPU has none (plume's
                       queries do nothing and read zeros), and behind plume's device thread queryResults() and
                       getResults() were two round trips to the page's thread after every workload, two of every three
                       of that thread's trips. Presents stayed within the noise (docs/findings.md, A page in a hidden
                       tab)
N64Recomp df17690      an op with $zero as its destination (lw $zero, ...) written (void)(<value>): done, nothing assigned
                       ("0 = MEM_W(...)" didn't compile)
RecompFrontend 75e5f85 on a page the file picker's input is held until the picker is answered (frontend/file_picker.cpp
                       too): Chrome holds an open picker's input only weakly, so a GC while it was open (6 s after
                       Load ROM on Conker's launcher) took it, the file went nowhere, and every Load ROM after was
                       ignored until a reload. A headless play's ROM was lost so once in about 20 plays
plume d554411,         a page's timed waits judged late as it plays, not only as it starts: while they're judged on
rt64 33e87a9,          time, RT64's present thread (sleepUntil()) and the VI thread (vi_sleep_until()) first wait up to
N64ModernRuntime       100 us for a frame and judge that wait, and once most of those in each of 10 seconds in a row
1ff690a                ended more than 4 ms late, presents and VIs go on the animation frames for the rest of the play.
                       Pokémon Snap's page in Firefox 158 (uncapped, RTX 5080) on timed waits presented 94 in 1 play of
                       4, and 172-176 in 6 of 6 that turned late at its menus or level; 206-218 with the switch
                       (docs/findings.md, Pokémon Snap's timed waits in Firefox)
rt64 2292159           a projection holding the camera split into view and perspective by the row where the view's Z
                       axis is largest, not row 0's alone, on every build: for a camera looking along the world's Z
                       that ratio of two fixed-point values near zero gave each frame another depth range, and a frame
                       interpolated between two lost what was far away (Perfect Dark's Air Base at its start, every
                       mountain gone to the clear colour in 1-5 of 30 shots, 0 of 180 with it)
rt64 cbe51a5           a VI whose vertical region ends before it starts gives no frame size, as a blank VI, on every
                       build: its height wrapped round to 4294967040 lines, Expand's horizontal scale to 14520022, and
                       every target drawn that frame was 16384 wide and stayed so (Perfect Dark's one such frame as its
                       menus start: then each mission's targets, 16384x960, through matchColorToDepthTargets). Its
                       regular plan in headless Chrome at 1256x645: widest target 1854, GPU memory 2598 MiB, not 4134
rt64 51c3fdd           RT64_FREE_DISCARDED_TARGETS (on with Emscripten): the render targets of a framebuffer discarded,
                       its RAM overwritten by the CPU, are set aside, given back to a draw that asks for them again and
                       freed once none has in WORKLOAD_QUEUE_SIZE * 32 workloads. RT64 kept a target for every
                       framebuffer address a game drew to: Perfect Dark's, at each mission's own addresses, grew
                       Chrome's GPU process from 1.4 to 4.76 GB over six missions, and to 2.17 GB with this
rt64 d19fdcc           WebGPU: a dummy depth target for each color target size, for the passes that draw no depth
                       framebuffer, freed 120 workloads after its last pass; one shared dummy, matched to every color
                       target, grew each to the biggest any had been (Perfect Dark's 320x1 mission targets, 1286x3,
                       drawn at its 576-wide menus' 1854x960)
rt64 a9eeacd           the interpolated targets grow under interpolatedMutex, which the present thread indexes them
                       under, on every build: a resize could move them while it read one (Pokémon Snap's port's fix)
rt64 a8bfc93           a triangle with a vertex at w <= 0, or projected 4096 pixels out, faces the camera and covers its
                       scissor in the pass's boxes, on every build: xyz / w put it anywhere, and a pass of only such
                       triangles had no drawColorRect and wasn't drawn in interpolated frames (Pokémon Snap's port's);
                       narrowed to a triangle crossing the camera plane by rt64 dd2fd23
rt64 a48552c           a pass's framebuffer is at least as tall as the viewports its triangles were drawn through, cut
                       to their scissors, on every build: an interpolated frame that put them lower than the box
                       fitted to the game frame lost a band at the bottom. Pokémon Snap's port takes the scissor's
                       bottom alone, which starts at 8192 lines
rt64 3879842           fill and copy cycle draws count as undithered for a framebuffer's dithered writeback to RAM, as
                       hardware draws them, on every build (Pokémon Snap's port's: its z-buffers filled with 0xFFFC)
rt64 3af6338           the primitive depth is z / 32768, as a triangle's 15-bit z is, not z / 32767, on every build: a
                       G_ZS_PRIM sprite sat a step deeper (Pokémon Snap's port's: Snorlax's sleep effect at a distance)
rt64 b1f0c37           a new tile copy's Id comes from a counter that only goes up, not the highest plus one, so one
                       a workload names from before destroyAllTileCopies names no new copy, on every build (Pokémon
                       Snap's port's; no game is known to show it)
rt64 47d43be           a texture scroll is placed between frames only while steady, S and T apart: same way as the last
                       frame's, 0.4-2.5 times as far, from this frame's start; any other is drawn where the game put it,
                       on every build. A one-time step slid in a frame late and a scroll that rests every other frame
                       slid back (Pokémon Snap's port's 4810bf6 and 60623fa)
N64Recomp 46395bb      div, divu, ddiv and ddivu by zero give the VR4300's results (quotient -1, or 1 for a negative
                       signed dividend; remainder the dividend), on every build: a bare / and % trapped, in wasm and
                       on x86. The lines Conker's own N64Recomp patch writes, so it takes them by a three-way merge;
                       its patch keeps them (recomp/n64recomp.patch, cgenerator.cpp): its build.cmd, the native
                       Windows build, applies no web patch, and its attract mode divides by zero
N64ModernRuntime       a Status write that changes a bit cop0_status_write doesn't handle (CU1, the interrupt mask)
0425eb8                stores it, on every build: it called exit(), which ended the page (Banjo-Tooie's boot sets CU1).
                       Banjo-Tooie's own patch writes the same lines, and keeps them: its desktop build applies only
                       its own patches (tools/setup_deps.py)
N64ModernRuntime       thread_queue_insert leaves a thread that is in the queue already where it is, and says so once,
9d3e57a                on every build: a second insert linked it to itself and hung the game. The causes known are
                       fixed on a page already (osStartThread on a thread not stopped, upstream's thread_queue_remove).
                       Banjo-Tooie's own patch guards thread_queue_insert and schedule_running_thread its way, and
                       keeps them for its desktop build, which applies no web patch
N64ModernRuntime       queue_audio_buffer reads a buffer given by its KSEG1 address through KSEG0's, and plays none
059e4fe                that doesn't lie in RDRAM's 8 MB, on every build: TO_PTR put KSEG1's 512 MB past RDRAM, the
                       guard region natively and whatever lies there on a page. In ultramodern, off ai.cpp's lines,
                       which Jet Force Gemini's own web patch converted its way; its pin moving onto v0.93.0 dropped
                       that (its desktop build has the base project's own conversion)
plume e16e003,         WebGPU: where a page's timed waits are judged on time (Chrome), a present's sleep to its slot
rt64 0e971b5           is plume's: woken by each animation frame before the slot and spun on the clock from the last,
                       no more than a frame and 2 ms. RT64's own 100 us sleeps there now and then took a tick, up to
                       16 ms, and woke a present 5-30 ms past its slot, and its pacing took the drops for a GPU falling
                       behind: Perfect Dark's page on a 240 Hz display presented 112-117 a second in Chrome, at 60 for
                       half a play, and 212-213 with this (docs/findings.md, A present's sleep in Chrome)
plume 9728862,         WebGPU: that sleep spins from a frame 0.5 ms before the slot, not 2 ms, and present-stats says
rt64 505e43e           how many ms a second it spun: a core's time wherever the display is faster than the game, it
                       fell from 635-646 to 462-483 a second for Mario Kart 64's page in Chrome at 174 animation frames
                       a second and from 405-412 to 304-310 for Perfect Dark's, at the same presents a second. A timed
                       wait can't take its place there: a tenth of Chrome's ended 4-16 ms late (docs/findings.md, A
                       present's sleep in Chrome)
N64ModernRuntime       ULTRAMODERN_RSP_TASKS_COPIED: an RSP task other than graphics runs from a copy of its OSTask and
0ec6c51                the RDRAM its data_ptr and data_size give, taken as the game starts it (the newest of each
                       OSTask's), and the RSP's DMAs read that copy: run late, an audio task read the start of one
                       command list and the rest of the next one Super Mario 64 wrote into the same buffer two VIs on,
                       and its page exited at aspMain's jump table, in 2 of 7 plays (docs/findings.md, A late audio
                       task)
N64ModernRuntime       on a page the stored ROM is written as <stored>.temp and renamed over it whole, and a stored ROM
a0d35b6                that won't open at Start Game goes back to the launcher: Rush 2's launcher checked the stored ROMs
                       while Load ROM's thread wrote one (RecompFrontend 7bbaa3c) and deleted it half-written, in 1 of 7
                       plays, and Start Game then ran the game with no ROM and trapped out of bounds
N64ModernRuntime       a0d35b6's way back to the launcher only when no ROM is loaded (recomp::is_rom_loaded): Ocarina
e4c932f                of Time keeps no stored ROM, hands the runtime the player's file with set_rom_contents before
                       Start Game and finds no stored one every time, and with a0d35b6 its page never started the game
N64ModernRuntime       Module.gameStarted called on the page's thread as the game's entrypoint starts, past the
4746426                launcher: the shell's on-screen controller for phones shows from there, plugged in as a
                       gamepad after SDL has started (SDL opens only a pad that connects later)
N64ModernRuntime       on a page the timer thread orders its timers by a copy of each one's timestamp, taken as it is
ba2551b,               added, not by the OSTimer's own, which osSetTimer rewrites on the game's thread: a timer
a25ea81                restarted while still pending moved inside the set, its erase missed, and it fired at every
                       pass with no wait, so Banjo-Tooie's page on a phone hung at a level change and ended in
                       Aborted(OOM); a25ea81 keeps the timers in a TimerSet with a std::set's calls, so the loop stays
                       each pinned runtime's own (ba2551b's copy of it didn't compile on ca568b6)
rt64 dd2fd23,          a triangle covers its scissor only where it crosses the camera plane, on every build: one wholly
baa3753                behind it draws nothing, and one wholly in front has its box from its vertices held to 8192
                       pixels. a8bfc93 made a pass of triangles behind the camera or off one side a write of its whole
                       framebuffer, and a texture read of it after a new tile copy: ~100 full-screen ones at the title
                       of Banjo-Kazooie, kept, 3.6 GB at 3840x2000 (Firefox: Out of Memory on an 8 GB card)
rt64 4e6c52e           on the web a tile copy is a texture copy (copyTextureToTexture), not a draw into a framebuffer of
                       its own: Perfect Dark's Area 51 - Infiltration cutscene reads ~210 regions back a present, each a
                       render pass in the browser's CPU, 11-14 passes a present after against 204-226 (docs/findings.md,
                       A framebuffer the game reads back)
rt64 343d64d           without descriptor indexing the TMEM pool uploads each run of entries that changed (16 apart at
                       most), not all from the first to the last: in that cutscene it rewrote 14-16 MB pools almost whole
                       every fifth present; with both, it presents 147-191 a second uncapped in Firefox against 74-112
rt64 8b9dce2           the inspector draws ImGui through plume on a page, whatever graphicsAPI says, with its font atlas
                       as its only texture (a draw of any other ImTextureID is skipped): a recomp's ImGui overlay, as
                       DKR-R-web's, opens on a page
rt64 24562c7           on the web a load block or tile copies a word-aligned 8-byte word into TMEM as two 32-bit reads,
                       not a byte at a time: 4.7% of the display list thread in Rush 2049's race on a phone
rt64 0db3a67,          present-stats prints the game's frames a second and the frames RT64 drew for them, so frames
b15112b                drawn under the game's rate times the interpolation are RT64 skipping them (docs/phones.md)
plume 5aa2cbe,         the device thread's waitForCommandFence() waits for the execution before the last, not the
rt64 30df1f5           one just queued, and an upload buffer is mapped at memory of its own on the calling side, its
                       writes copied for the backend's at unmap(): RT64 waits after each list, each wait a trip to
                       the page's thread behind everything queued there, 5.5-6.7 ms of each interpolated frame on a
                       phone, so RT64 skipped the second frame of 35-45% of Rush 2049's game frames; 1-5% with this,
                       and 44.8 presents a second against 39.7
rt64 63703df           a TMEM hash takes a CI4 texture's palette indices from 16 pieces of its byte set, not a loop
                       over 256 values, and each run of used palette indices in one update, not 8 bytes an index:
                       the same bytes and hashes (2,000,000 random tiles compared), on every build; Rush 2049's race
                       hashes about 65,000 textures a second, 97% CI, and on a phone a CI4 hash took 0.9-1.1 us
                       against 1.5-2.6
rt64 32aa316           with ImGui 1.92 or later (IMGUI_HAS_TEXTURES) the page's inspector makes, updates and destroys
                       each texture ImGui asks for (ImGuiBackendFlags_RendererHasTextures), each draw binding its own,
                       in place of 8b9dce2's one font atlas, which compared an ImTextureRef with an ImTextureID: Jet
                       Force Gemini's rt64, on ImGui 1.93, didn't build for a page
rt64 7844c07           RT64_UNEVEN_FRAME_RATES times a frame at the slowest of the last three's VIs, not the fastest,
                       while it took 3 or more of the last 8 frames: Rush 2049's race on a phone, its own hold off,
                       53 presents a second against 38-42, as a game at 60 that the phone holds to 30-50 mixes frames
                       of 1 and 2 VIs and at the fastest got one drawn frame each
rt64 330f84a           render to RAM's late copy lands at a list's start only once the GPU has it, else at the next
                       VI that finds it ready or where the next list's draws are synced: on a phone the wait for the
                       GPU at each list's start was a quarter of the display list thread's time, and Conker's game
                       frames 15-21% more
plume f3cb1a7,         an upload buffer of 16 MB or more maps the backend's memory on the device thread, as before
rt64 e74c09d           5aa2cbe, without a copy of its own on the calling side: that copy doubled each buffer in the
                       heap, and RecompFrontend's buffer for its launcher's images (an SVG drawn at 4K) took
                       GoldenEye's page, which boots at 1458 MB of its 1536, past its heap 1.7 s after load
rt64 9c88af0           7844c07's slowest of the last three only where the fastest took one VI: a game at 30 mixing
                       frames of 2 and 3 VIs or more is timed at the fastest again, as RT64 skipped the third frame it
                       set each; on a phone, with State's layout right (rt64 43ef41c) both ways, Diddy Kong Racing
                       presented 58.3 and 58.7 a second against 57.0 and 54.7
rt64 b173eb3,          on the web a present is dropped for a newer one only once its own workload is done and the
rt64 01d734b,          newer one's is too, not as it is taken from the queue: where workloads end after the game's
rt64 2f9290c           next present comes, every present found a newer one queued and was dropped, and Banjo-Tooie's
                       page on a phone showed nothing from its attract's second level change on, its game still
                       running; 01d734b moves the function it adds out of the lines Jet Force Gemini's own RT64
                       patch changes, and 2f9290c out of where Pokémon Snap's port adds one, where its web fork's
                       three-way merge put it inside that function without a conflict
rt64 43ef41c           RT64_UNEVEN_FRAME_RATES is a PUBLIC definition, as RT64_GAME_FRAME_WORKLOADS is: 7844c07 put
                       fields of VIHistory under it in rt64_vi.h, so a recomp's own code that includes rt64_state.h
                       (Diddy Kong Racing's F3DDKR and scenery code, Pokémon Snap's render context) saw every State
                       member after it at another offset than rt64 did; Diddy Kong Racing's race on a desktop GPU
                       presented 47-68 a second from v0.109.0 on, against 287-305 before and 291.8 with it
RecompFrontend 4c15260 on a page the menus upload an image 16 MB of rows at a time: the copy buffer, kept at 1.5
                       times the largest image yet with plume's copy of it in the heap, held 371 MB of GoldenEye's
                       heap for its launcher's SVG background (10723x6032 at 3840x2000), 94 MB of Banjo-Kazooie's,
                       whose heap's break fell to 748.3 MB from 841.0
rt64 9086c93,          frame matching pairs a hash's calls by what each adds (its range of matrices, its tiles, its
rt64 3c6a1cc           look at), not every call with every one of the previous frame's: a group of alike calls cost
                       its square, and in Banjo-Tooie's levels (up to 398 calls of one hash, 167,000 pairs of calls a
                       frame) the matching took 18-23 ms of the workload thread's game frame on a phone; the sets it
                       fills are the same, in 14,715 scenes compared. 3c6a1cc takes out the include 9086c93 added
                       where Pokémon Snap's, Diddy Kong Racing's and Jet Force Gemini's own RT64 patches add theirs
rt64 737169e           a load taller than TMEM skips the rows the later ones overwrite from the row it ends on,
                       assigned rather than added to where it starts (a load starting past TMEM's first byte wrote
                       up to 4 KB past TMEM), and only where the rows have no gap between them or the stride divides
                       TMEM: the same bytes as each row written in turn in 600,000 random loads, the old skip wrong
                       in 541,644 of the 541,823 it took; on every build. Majora's Mask's and Banjo-Kazooie's tall
                       loads take it, from TMEM's first byte without gaps, which the old skip got right too
rt64 15e8e91           the flat, multisampled dual-source RasterPS gets VERTEX_FLAT_COLOR: 85a6ad5's line for it was
                       garbled, and CMake passed dxc the pieces, so it was the smooth one; nothing includes it (a page
                       draws without MSAA), so no binary changes
rt64 1c9e639           with render to RAM's late copy and a frontend's Application::Core::rdpDone, a list that ends at
                       its full sync tells the game its RDP is done once its draws are interpreted and its tiles
                       loaded, before RT64 records and submits its last batch, that batch's framebuffers kept whole
                       for it to read; a pending copy still lands before the next list's RDP is done, at its start,
                       and a desktop build (no rdpDone) is unchanged (docs/phones.md, What holds a page back)
N64ModernRuntime       Emscripten: ultramodern::renderer::rdp_done() sends a graphics task's DP message from inside
51dd220                send_dl, and dp_complete() doesn't send it again (take_rdp_done()); nothing calls it on a
                       desktop build
RecompFrontend 8c7de5e Emscripten: RT64's Application::Core::rdpDone is ultramodern's rdp_done(), only while send_dl
                       runs a game's task (a pipeline warm-up or a dummy workload tells the game nothing)
plume a501afa,         the swap chain puts the canvas's asked-for size back after configuring its surface, which set
rt64 40b0ff6           it to the size resize() had read: on a phone, back in Chrome from another app, the tap that goes
                       fullscreen and then landscape resizes twice in 0.3 s, and 2 of 6 tries on GoldenEye's page lost
                       the landscape size that way, the game drawn upright and stretched across the landscape screen;
                       with it 6 of 6 kept it
rt64 9b87e67           with Emscripten, a tile that finds no tile copy samples the one of a 16 or 32-bit framebuffer
                       row loaded whole at its TMEM address, as a one-row tile, whatever its own size and line say;
                       texcoords that leave the row sample TMEM again: Perfect Dark's night vision copies each row
                       through a 513x9 tile of line 160, and drew each from RDRAM, at 30 (docs/findings.md, Perfect
                       Dark's night vision)
rt64 dd45bdc           with Emscripten, a sync asked for by TMEM past what a call's texcoords sample from its tile's
                       address is left out (fullSync()): Perfect Dark's HUD glyphs, 7 words through a 32x32 CI4 tile
                       that reaches the rest of the goggles' last row, synced once after each of their passes
rt64 f99c2e4,          with Emscripten, a framebuffer row's tile copy is judged by the game's own rectangle, not the
rt64 40ec5c2           one Fix LR with Scissor stretched a pixel to the scissor: Perfect Dark's night vision's second
                       to last row sampled TMEM and synced once a frame (docs/findings.md, Perfect Dark's night
                       vision); 40ec5c2 moves its line off Pokémon Snap's own rt64 change to the file
rt64 2c4230e,         RT64_INTERPOLATE_CAMERA_EYE: a camera's eye is lerped on the line between its two places and
rt64 df06c6b,         each interpolated view's translation put back from it, its lerped axes kept; lerping the view's
rt64 2f08ac9          translation, the eye in the view's own axes, took a camera far from the origin that turns off
                       that line (F-Zero X's, 12,000 units out, up to 25 units) and what is near it swung; df06c6b and
                       2f08ac9 move its lines off those Conker's and Pokémon Snap's own rt64 changes to the file
rt64 110f851           with Emscripten, render to RAM's copy from RAM with no previous buffer unbinds its read set's
                       gCurInput, which kept a buffer a later copy's bigger one may have freed since: plume's WebGPU
                       set builds its bind group from every binding, so it would read the freed buffer
plume 6109ba1,         a descriptor set's binding of a buffer destroyed since is left out of its bind group, as an
rt64 1b46172           unset one is, and logged the first 8 times: reading the freed buffer's handle threw ('reading
                       size' in wgpuBufferGetSize) on the device thread and the page never presented again, as F-Zero
                       X's did at 4K in Chrome on a fast desktop GPU with its race's depth buffer copied at two sizes
rt64 fcbf916,          the GBI database knows L3DEX2.fifo 2.06, 2.05's text with data of its own, on every build: a
rt64 839e4c6           game that loaded that line microcode had no GBI, so its lists read the command table from near
                       address 0 and the page trapped ('function signature mismatch' in send_dl); 839e4c6 keeps its
                       data segment in an array of its own, so CBFD's and Jet Force Gemini's own rt64 changes, which
                       change dataSegments' count, still apply
rt64 bce5e11           RT64_GAME_FRAME_WORKLOADS, in place of 179adb8's RT64_OFFSCREEN_WORKLOADS: the workloads a game
                       frame is drawn in (one per RSP task the game ends with a full sync), up to the present that
                       shows what they drew, are interpolated as one frame, matched against the one before as a whole
                       and all drawn for each interpolated frame; the queue holds 16. Mario Party's village, a
                       minigame's instructions and the minigame drew exactly the game's 30 (headless Chrome 155,
                       3840x2000 uncapped, RTX 2070, two interleaved pairs: 30.2 and 30.6 presents a second) and
                       interpolate (246.1 and 238.9). A scene stays in one workload, as matching reads it through
                       that workload's maps alone; the frame's rate is read through upstream's own lines, beside which
                       Conker's own rt64 change sits
rt64 997f61f,          the VI's viewport into the swap chain has its edges on whole pixels, on every build: a target
rt64 83d4be7,          rounded up to whole pixels (Auto's 1708x960 at a 1600x900 canvas under Expand) letterboxed the
rt64 46f182f,          picture by a third of a pixel, and D3D12 drew no row past the viewport's last whole one, in
rt64 7d5de03           Chrome's WebGPU and natively, so a canvas's or a desktop window's last row stayed black (Turok
                       2's at 1920x1000 under Expand); 83d4be7 rounds in fromHDtoWindow and 46f182f with roundf and no
                       include, out of the lines Wave Race's and Pokémon Snap's own rt64 changes change, and 7d5de03 on
                       every build, where 997f61f did it with Emscripten only (7d5de03 has b1d62e4's message by
                       mistake: its own is the empty fedf39f's, after it)
rt64 d64a926           RT64_GAME_FRAME_WORKLOADS's frames drawn whole: a workload that draws nothing isn't an offscreen
                       pass, a shown framebuffer is any of the VI's last eight different ones (not viHistory's last
                       three VIs, which miss a third framebuffer shown now and then) and the queue holds 32, so a frame
                       of up to a dozen workloads fits beside the one before and the next; each ended Mario Party's
                       frames early, and the frames between the game's showed its board without HUD, text or characters
rt64 5f104ed           RT64_GAME_FRAME_WORKLOADS: a frame with fewer workloads that draw than the one before is held
                       at a wait for the rest of them, up to 34 ms: a present showing the frame before came in the
                       middle of Mario Party's next one about every 0.4 s, and each half, matched against the whole
                       frame before, drew Toad tiny and an object beside him huge between the game's frames
rt64 e0f41b3           RT64_GAME_FRAME_WORKLOADS: a frame's interpolated frames stop when the workload queue is full,
                       as when the next frame has ended: the game waits for that frame before it queues anything more,
                       and past InterpolatedTargetSlots (8) its frames waited for presents that never came. Uncapped
                       (12 frames a 30 fps game frame) Mario Party 2's page stopped for good in its opening after
                       27-46 s, render, present and game threads each waiting for the next
N64ModernRuntime       upstream merged in at cdf5abb, the runtime Conker pins: recomp::Configuration
67c3139                gains argc/argv (--game, --game-mode; a page passes none), and the VI thread skips an update
                       while no VI mode has been set, where it read a null mode
rt64 ea445cc           RT64_GAME_FRAME_WORKLOADS: a present after part of a frame holds it for the rest as a wait
                       does, once it has fewer workloads that draw than the frame before: Mario Party's VI showed a
                       board frame's framebuffer after the first of its three or four tasks a few times a minute, and
                       the frame ended there drew its 3D alone, without characters, Toad, HUD or text, for a frame
rt64 6a06f75           RT64_GAME_FRAME_WORKLOADS: a held frame waits up to 300 ms for the rest of its workloads, or
                       until the present queue is full, not 34 ms: on a busy host Mario Party's board showed a frame
                       in about 60 part-drawn as the characters jumped out of the tube, its rest up to 260 ms late.
                       RT64_FRAME_LOG prints each game frame to stderr as it ends (why, its workloads, presents,
                       waits), to read beside a window's captures
rt64 9a700cc           RT64_GAME_FRAME_WORKLOADS: a workload not paired with one of the frame before's draws its own
                       transforms, as process() decides, where the empty interpolated ones were uploaded: Mario
                       Party 2, running late as a turn began, drew its next frame into the framebuffer it hadn't
                       shown, one frame of twice the workloads, and uncapped its board's background drew off the
                       screen between frames, black in 6 of 60 shots, none after. A page opened with ?frame-log
                       prints RT64_FRAME_LOG's lines to the console
rt64 4b71075           the same in process(), which fills such a workload's interpolated transforms with its own, and
                       upload() as upstream has it: Snap64's RT64 and Jet Force Gemini's and 1080's own patches fix
                       it on that line their own way, and the web's patch met their lines
rt64 5a80f01           with Emscripten, a block loaded from part of a framebuffer row has a tile copy as wide as what
                       it loaded, not to its row's end, which checkRowTileCopy() turned down (rt64 9b87e67): Perfect
                       Dark's IR scanner loads each row crossing its lens as three pieces, and the two that end inside
                       the row each waited for the framebuffer in RAM, at 1.9 frames a second
rt64 635551d           with Emscripten, a load ends its framebuffer pair only if its bytes meet one of the pair's
                       newest 8 rects drawn or the box of the older ones, not any row of the box of them all: each
                       IR scanner piece after a row's first ended a pair, 123 a game frame, and Perfect Dark held 30
rt64 081411f           the same rects kept by drawColorRect itself (its merge() and reset()), so the lines that draw
                       are upstream's again: Jet Force Gemini's own patch changes the RSP's
rt64 e549855           RT64_GAME_FRAME_WORKLOADS: a frame of offscreen passes alone is held at a wait, as one with too
                       few workloads is, for the workload that draws what the VI shows: Jet Force Gemini's shadow
                       pass, the next frame's, came before the present that waits for it on a fast host, ended there
                       as a frame of its own with one present, and the frame after was matched against it, so
                       Goldwood showed no in-between frames, 60 presents a second uncapped
rt64 cad03e4           RT64_SCISSOR_INSIDE_FRAMEBUFFER: an extended scissor past the framebuffer's left or right edge
                       counts only to it in the area a framebuffer pair drew in, which tells what covers the frame's
                       whole width (a projection RT64 keeps at its aspect, a fill it widens): mario-party-engine's
                       wipe draws under one aligned to the centre that reaches far past 4:3, and on each frame of a
                       wipe Mario Party 1's sprites (its HUD, a board's title card) and a star wipe's shape were
                       drawn stretched to the window's width
rt64 87037a9           RT64_GAME_FRAME_WORKLOADS: two frames with different counts of workloads that draw pair them by
                       camera, leaving out the longer list's extras where the pairs' cameras differ the least, still
                       in order, not by position: Mario Party's Toad in his corner of the board is a workload of its
                       own camera that comes and goes, and at each change every workload after his was paired with
                       another's, Toad's with the board's (1951.75 apart), so Toad on his cloud was drawn huge in the
                       middle of the board between frames. Frames with as many keep the pairing in order unless shifted
                       (6ee9b9e)
rt64 4e6ef9a           RT64_GAME_FRAME_WORKLOADS: a held frame ends when the game waits for a free present, not when
                       the present queue is full, which only says its next present will wait: the rest of the frame
                       came before that present, and Mario Party 2 drew a frame in two 2-20 times in 5.5 minutes, its
                       text, HUD or a rules screen's title and buttons missing for a frame (0 since)
rt64 759e12a           RT64_GAME_FRAME_WORKLOADS: the workload queue holds 64, so a frame of up to 21 fits beside the
                       one before and the next: at 32 a frame fit beside one of 16 only 15 workloads, and Mario Party
                       2's Tile Driver, 15-17 a frame, ended 817 frames at the full queue in a 9.3-minute run, its last
                       workload, the PAUSE window, drawn as a frame of its own. A game of one workload a frame holds 64
                       frames' buffers, and the texture cache's ages, counted in WORKLOAD_QUEUE_SIZE, double
rt64 fd000f3           RT64_GAME_FRAME_WORKLOADS: a frame cut short (a wait, its hold's limit, the full queue) and its
                       rest count as one game frame where both draw to the framebuffer the VI shows and the game frame
                       before drew to another: the rest alone set how many workloads that draw the next frame needed
                       before a wait could end it, so a game whose present of a frame waits on the next frame's first
                       workload had its frames cut in two for good once one was, Mario Party 2's page Tile Driver's
                       for the whole minigame, two of its boxes or its PAUSE window missing every other frame
rt64 e4f59dc           RT64_GAME_FRAME_WORKLOADS: a present waits for the last workload that drew the framebuffer it
                       shows, not the newest queued: Mario Party 2's minigames queue a frame's present after the next
                       frame's first workload, so the present's wait cut that frame in the middle, or, held, held the
                       game too, Tile Driver's page at 5 game frames a second
rt64 3313c77           RT64_GAME_FRAME_WORKLOADS: a present holds the interpolated frame counters it takes until it
                       ends, a frame waits for the other set to be shown only while a present holds it, and starts on
                       a set only once none does: a present that waits for the workload that drew its framebuffer can
                       take the next frame's set, leaving the one before to no present, or still hold its own two
                       frames on, when the frame switching back reset it, and Mario Party 2's page stopped 3 s into
                       its boot
N64ModernRuntime       the graphics thread takes its actions in the order they were queued, whichever thread queued
ef84ceb                them, on every build: moodycamel's queue keeps one thread's order only, so a game's first task
                       of a frame, drawing into the framebuffer the VI's last screen update shows, could run before
                       that update, which then presented the framebuffer with the next frame's 3D in it, about one
                       present in 1,100 on a busy host (Mario Party 1's flash of a new scene before its star wipe).
                       DKR-R-web's runtime-host-task-lifetime.patch takes no context from the line it changes
N64ModernRuntime       ULTRAMODERN_SCREEN_UPDATE_AFTER_VI: the VI thread queues a VI's screen update after it swaps in
c700131 f491ca7        the framebuffer the game gave it, right behind the workloads that drew it: queued before the
                       swap, it showed the framebuffer a VI late, after the next frame's first workloads, so
                       RT64_GAME_FRAME_WORKLOADS ended most frames at a wait for a workload instead of their present
                       and a frame still drawing was shown in parts (Mario Party 1's new scene for a frame inside a
                       star wipe, as the first frame stalls on the wipe's mask load)
plume 21dc1de          WebGPU: a lost device is replaced with a new one (plume_webgpu_device.js), and the device made
                       on it says isLost(), a new RenderDevice method; one lost within 10 s of being made isn't, nor
                       one whose replacement can't be had, and the page's plumeWebGPUDeviceLostForGood() says so
rt64 e9af13c           a lost WebGPU device that plume replaced: the next screen update ends RT64 and sets it up again
                       on the new device (Application::replaceLostDevice()), the game carrying on from the same RDRAM;
                       a render hook makes its objects again through SetRenderHookReplaceDevice(), not deinit and init
RecompFrontend c0c49c6 Emscripten: on a replaced WebGPU device the menus' render interface releases RmlUi's textures
                       and its own objects and makes them again on the new one, RmlUi and every context kept
rt64 756daf5           RT64_GAME_FRAME_WORKLOADS: a change of the swap chain's size or the framebuffer configuration
                       waits only while a present holds a set of interpolated frame counters, and leaves neither set
                       with frames for a present to take from the targets it clears: it waited until the current set
                       had been presented, which since e4f59dc no present may do, and Mario Party 2's page froze for
                       good at a window's resize now and then
rt64 cbe7e09           RT64_PACKED_RSP_INPUTS: a packed input buffer for each workload slot of a frame, an input copied
                       into it only when its BufferPair's uploadSerial changed: an interpolated frame copied every
                       input of every workload again, a third of Mario Party 2's Tile Driver's WebGPU commands
plume 1e0acca          WebGPU: a buffer's size kept, and the bind group keys and layouts built in reused thread_local
                       strings and vectors, not new ones thousands of times a frame drawn in many workloads
plume 2688f88          plume_device_thread: a command list records into a recording the device thread is done with,
                       so its commands are freed on the recording thread, not on the page's after their replay
rt64 f323a44
rt64 f6a01be,          RT64_SKIP_COLLAPSED_MATCHES: a transform that collapses what it draws (a zero determinant: a
rt64 35fd6cd           scale of 0, a matrix of zeros) is never paired with one that doesn't from one game frame to the
                       next: Mario Party 2's board hides the star Toad hands out with matrices of zeros, which were paired
                       with the frame before's, and the frames between drew its triangles across the view in front of the
                       board, a flat light grey; 35fd6cd puts back the line endings f6a01be changed
RecompFrontend bf01590 RECOMPINPUT_SINGLE_PLAYER_UNTIL_ASSIGNED: a game that turns single-player mode off (four players,
                       each pad its own port) plays as single-player mode until players are assigned, every pad and the
                       keyboard player 1, the controls page with Assign players in its header
RecompFrontend 30b24c7 RECOMPINPUT_SINGLE_PLAYER_UNTIL_ASSIGNED: once players are assigned the keyboard plays only its
                       player, or player 1 while nobody has it (it played every pad's player), and a keyboard player's
                       own profile with no keys gets single-player mode's; off the lines a game's join-on-first-press
                       patch and upstream's newer RecompFrontend change
rt64 89abe33           RT64_PARTIAL_SCREEN_PAIRS: a framebuffer pair that draws into a framebuffer the VI shows and
                       whose scissors leave out more than a tenth of its width is judged by the whole screen in a wide
                       window: a game that sends a view of a split screen in an RSP task of its own made a pair of
                       that view alone, and Mario Party 3's Motor Rooter drew its right view's tunnel unnarrowed out
                       to the window's edge, and Fridged Bridges three of its quarters widened to the window's edges,
                       while the view drawn in the task with the frame's clear stopped at 4:3; one under an extended
                       scissor (a widescreen patch's, as Mario Party 3's board wipe is) is left as it was
rt64 9e86102           an alpha compare under ALPHA_CVG_SEL without CVG_X_ALPHA keeps every covered pixel, on every
                       build: the RDP's tests the pixel's coverage then, not the combiner's alpha, and Mario Party 2's
                       engine draws a minigame's background picture (Honeycomb Havoc's sky, tree and ground) so with a
                       combiner alpha of 0, which RT64 drew none of, black on the desktop and the web; such a draw takes
                       a threshold of 0, its shader unchanged
plume 8618d66,         an UPLOAD buffer's memory in the heap lives only while it's mapped: WebGPU's shadow of it and
rt64 11940aa           the device thread's copy on the calling side are made at map() and freed once unmap()'s data is
                       written, where each was the buffer's whole size for its whole life, two copies of every buffer
                       pair RT64 keeps in each of its 64 workloads (docs/findings.md, Memory); one of 16 MB or more
                       still maps the backend's on the device thread (f3cb1a7)
plume 73a6625,         Vulkan: a scissor or clear rect past the target's edges is clamped to it, as a GPU clips it (a
rt64 138edee           wide window's extended scissor starts left of 0); Mesa's lavapipe wrote past the image into the
                       heap, and Mario Party 3's Linux build crashed seconds into its opening. Desktop only
plume e69d031,         WebGPU: where the browser builds pipelines off the device (Chrome), a compute pipeline is built
rt64 febfa83           with createComputePipelineAsync when it's created, for the layout predicted from its set layouts
                       and its WGSL's declarations, and again when a new binding stage changes it; built at its first
                       dispatch, Chrome compiled it in line on its GPU main thread, 50-125 ms on a profile's first visit,
                       and Dinosaur Planet's render-to-RAM copy and sound waited behind RT64's texture decode,
                       framebuffer write and RSP pipelines at its boot (docs/findings.md, Compute pipelines built at
                       their first dispatch)
rt64 8cc291f           a target copied into one of the other kind (its last write was the other's) is copied only
                       inside it, on every build: the last write's rect starts left of x 0 where a wide window's 3D
                       reaches past the 4:3 picture, and copyFromTarget took it unsigned, so its viewport began at
                       4294965248 for -2048, which WebGPU refused and lost the frame's command buffer (a minigame's
                       end in a wide window, a window made narrower mid-play); the copy shaders read each pixel at
                       its own position, so the part inside is what a GPU draws of the whole rect
RecompFrontend 8ed21f5 RECOMPINPUT_PADS_IN_ORDER, an option a game of several players turns on (off on the desktop and
                       the web alike): until players are assigned each pad plays a port of its own, in the order they
                       were connected, and the keyboard port 1, where every pad played every port; with
                       get_detected_controller_count() for the game's get_connected_device_info
RecompFrontend ec948d3 get_detected_controller_count() counts the controllers SDL has opened, not the list poll_inputs
                       fills: a game asks which ports have one in osContInit, before its first read, and saw port 1
                       alone, so F-Zero X's VS Battle offered one player with four pads plugged in
rt64 2ae8560           the VI draws black where it shows more of the framebuffer than the target has, with WEBGPU:
                       the desktop samples there through a BORDER sampler, black, which WebGPU lacks and plume clamps
                       to the edge, so the target's last row repeated to the picture's edge (a game that draws its
                       frame lines short of its VI's lost its bottom border to 27-33 rows of streaks at 1256x645)
RecompFrontend         RECOMPINPUT_SINGLE_PLAYER_UNTIL_ASSIGNED: Reset to defaults gives the first keyboard player in
8570279,               player order the default keys (upstream cleared every keyboard player's, which left a player
62d7edc                alone on the keyboard none), and only that one's empty profile gets single-player mode's keys,
                       not a second's sharing the keyboard; the controls page's controller and keyboard toggle shows for
                       a player 1 on a pad who still plays the keyboard (profiles::controller_player_has_keyboard), so
                       its keys can be seen and changed
RecompFrontend 197853d a page rumbles the gamepad behind a joystick by the browser's index, found once with SDL's own
                       SDL_CreateJoystickName over each gamepad's id: it looked the gamepad up by the joystick's name,
                       which is the id cut to 63 bytes and renamed, so a pad whose id runs longer (Chrome's for a
                       DualSense, a DualShock 4, an Xbox pad over Bluetooth) or that SDL renames never rumbled
RecompFrontend 060709f a gamepad already there as SDL starts (pressed as the page loads) is opened: the pointer lock's
                       filter went in with SDL_SetEventFilter, which empties SDL's queue, the SDL_CONTROLLERDEVICEADDED
                       SDL_Init queued for it included, so the pad played nothing until plugged in again
RecompFrontend 0564a83 an SDL_QUIT with no window close before it quits a running game at once, on every build: SDL sends
                       one for SIGTERM and SIGINT (a session logging out, timeout, Ctrl+C), and the quit prompt it
                       opened had nobody to answer it, so a Linux build ended only at a SIGKILL. A window's close
                       still asks first
RecompFrontend 369e606 0564a83's window close noted before sdl_event_filter's switch, not in an SDL_WINDOWEVENT case:
                       a newer RecompFrontend has that case already (its HiDPI one), and the two didn't compile
N64ModernRuntime       load_overlays loads nothing for a ROM range inside one section, on every build: its first
8d99dc5                section starting in the range came after the first ending past it, and the loop waited to meet
                       it, walking off the section table into load_overlay (a game reading an overlay in pieces, as
                       Paper Mario's nuPiReadRom does in 0x2000-byte ones, an access violation on the desktop)
N64ModernRuntime       a Flash page number wraps at the chip's 1024 pages, as a console's Flash does, on every build:
a161995 7c9f704        osFlashReadArray, osFlashWriteArray and the page erases took a page with no bound, so a page
                       outside the chip (Paper Mario's file menu reads page -128 for a file with no save yet) read far
                       past the save buffer and the program crashed. a161995 wrapped it in the save buffer's functions,
                       which racer-web's and DKR-R-web's own patches rewrite; 7c9f704 puts those back and wraps the
                       page in the Flash calls
N64ModernRuntime       ULTRAMODERN_VIS_WAIT_FOR_RENDERER: no VI comes while the graphics thread has spent over 100 ms
0a44618 05d95be        on one action (a list, a screen update), so a stall there is one long VI to the game. It is told
                       its RSP task is done before RT64 reads the list, and a game that steps its logic whatever its
                       lists do (Paper Mario's) went on to its next map while a readback waited 4-6.6 s on Firefox's
                       in-line pipeline builds: the list RT64 was still reading pointed at what the load put there,
                       and the page trapped or stopped drawing. 05d95be times it by the graphics loop's turns on the VI
                       thread's own clock (a worker's time and another's don't agree in Firefox), on lines DKR-R-web's
                       own patches leave alone
rt64 6dad6a7           a page draws in the standard framebuffer format whatever the high precision setting, with
                       RT64_WGSL: On made its targets rgba16unorm, a render target in WebGPU only with the optional
                       texture-formats-tier1, so createTexture failed at the first and the page trapped; the WGSL
                       shaders' framebuffer storage textures are rgba8 and the prebuilt shader lists are recorded at
                       the standard format, so the feature alone wouldn't draw it (a game's own default On, as Jet
                       Force Gemini's and Dinosaur Planet's desktop builds have, or DKR-R's Modern profile's)
rt64 75184f8,          RT64_GAME_FRAME_WORKLOADS: a frame the thread that queues the workloads waits for itself isn't
rt64 71e67b4           held for the rest of it (6a06f75, e549855): nothing more comes until that wait ends, so the
                       hold ran out its 300 ms. Pokémon Snap's port waits for each list's workload before its game
                       goes on, and its camera check after a course, a frame of offscreen passes alone for each
                       photo's thumbnail, drew nothing for 760-860 ms at a time, six gaps a visit, 150-250 ms since
                       (headless Chrome, uncapped, RTX 2070, an idle host); 71e67b4 keeps the thread outside the
                       lines DKR-R-web's, Jet Force Gemini's and Rush 2049's own patches change
rt64 33d3125           a framebuffer pair whose framebuffer changed format (new, a new width or pixel size, or its RAM
                       rewritten by the CPU) syncs only when a pair since the last sync drew into that RAM: its target
                       is cleared and read whole from RAM when the workload records, so a sync is needed only for what
                       those pairs haven't copied there yet. Pokémon Snap's camera check rewrites each photo's
                       thumbnail framebuffers between lists, so every one was new and a 22-pair list synced 18-22
                       times, 4-16 ms each on WebGPU; it syncs 10, at the depth buffers that share RAM with a pair's
                       colour, and its longest gaps went from 150-250 ms to 114-188 (headless Chrome, uncapped, RTX
                       2070, an idle host). A desktop build keeps the sync at every format change
rt64 5051342           a new workload marks the RSP's projection and MVP changed, so a list that draws before it loads
                       one adds them to its own transforms: it drew with the ended workload's indices, and frame
                       matching wrote past its view-projection map (Rayman 2's intro story, an access violation in
                       RigidBody::updateDecomposition on its desktop build). Desktop builds too
rt64 d18a5ad           254dee3's count on the CPU kept after render to RAM draws into the read buffer: the rows
                       copyToRAM reads back go into the CPU's copy of it, and the count goes to the GPU only while a
                       write nothing read back is pending. Pokémon Snap's camera check rewrites 16 framebuffers the
                       list before drew and copied to RAM, each counted on the GPU (44-56 ms of a 150 ms list); a test
                       build making both counts found them equal in all, and none of the camera check's goes to the
                       GPU since: checkRDRAM's time there 7.6 s → 1.1 s, a thumbnail list about 155 ms → 101 (headless
                       Chrome, uncapped, RTX 2070, a busy host)
N64ModernRuntime       a mod linked in ahead of time (register_precompiled_mod) loads with a hook on a function it
51317a9                replaces, with IS_WASM: the replaced function's hook slots go on the replacement's redirect,
                       which recomp_redirect runs them around, where the desktop's live recompiler writes them into
                       the replacement's code. It failed with OfflineModHooked, so a mod that both replaces and hooks
                       a function (Dinosaur Planet's Dinomod Enhanced, four) couldn't be built into a page
rt64 217b527, ca7dc8d  presents dropped while the rest went out on their slots don't pace a page: pace() counts drops
                       only while fewer than 95% of the presents its window's rate makes went out in the 2 s. A present
                       queued sooner than its game frame's slots end is dropped with the GPU idle too: Dinosaur
                       Planet's page queued 45 presents a second for 30 game frames in its CloudRunner flight, and
                       went to one present a game frame and stayed there, each try of the number above falling
                       straight back, 45 presents a second against 240 for the last 65 s of a play (Chrome and
                       Firefox, a 240 Hz display, the GPU 2% busy)
N64ModernRuntime       on Windows RDRAM's 4 GB range is reserved and only its 512 MB committed, on every build: all of it
d5cac2c                was committed PAGE_NOACCESS, which counts against Windows' commit limit, so a PC with less than
                       about 4.6 GB of commit to spare showed "Failed to allocate memory!" and never started a game
                       (Mario Party: Recompiled peaked at 4650 MiB; in a job that held a process to 3 GB it showed that
                       box). A reserved page faults on access as a PAGE_NOACCESS one does
rt64 65fd38d           a decomposed matrix's perspective solved with the inverse untransposed, as recomposeMatrix puts
                       it back, on every build: glm's transpose, for its column-major indexing, brought the translation
                       in, and a far, small object's rounding in its last column became a perspective as large as its
                       translation over its scale. A frame between two kept the current one's and drew it at a clip
                       depth of -1.7e10, in front of everything (Rayman 2's prison cell: a dark fan beside Rayman in
                       about 1 of 4 frames drawn between two, 0 of 40 with it)
rt64 6607645           RT64_STRETCH_CPU_CHANGES, off on every build, Emscripten's too, for a game to turn on: what
                       the CPU writes into a target wider than 4:3 covers its whole width, not its 4:3 middle, so a
                       full-screen effect a game draws from the CPU, written squeezed by as much, reaches the sides
                       (Rayman 2's scene transition, its blotches stopped on a straight line at the 4:3 edges)
rt64 08427aa           a slow texture scroll (a quarter texel every few frames, or on two of three) moves on every
                       frame drawn, at the rate it moved over about its last 32 game frames, steered toward half a step
                       behind the game's place and never ahead of it, where it was drawn a step at a time, or placed on
                       some frames and not others (Rayman 2's sky in its intro, its language menu's water). A steady
                       scroll of a texel or less a frame is drawn as before. Every build
rt64                   vertices a game's CPU moves under a matrix it keeps, in a group with no matrix ID and vertex
a03baa2, f32b1bf,      interpolation off, move between frames from where the last frame drew them, when both frames have
0ea4496, 0372264,      as many and none moved further than their box's largest side: they moved only on the game's own
70d034d, cd84fe5       frames against everything else moving on every frame drawn (Rayman 2's menu cursor). Not when a
                       sample of up to 64 of those that moved finds 3 or more, and one in 20, with another of the last
                       frame's vertices at under a quarter of the distance to its pair: a buffer refilled with as many
                       other vertices (Mario Golf's course terrain as a hole's flyover pans) tore into loose triangles
                       between frames, and a model held still that draws two parts in each other's order (Paper Mario's
                       house walls, sorted by depth, in its attract demo) drew each halfway to the other's place, a
                       wall gone and a beam across the room, where a sample of all its vertices missed the few that
                       moved.
                       Nor when their texture coordinates changed other than all by the same amount (a scroll): Paper
                       Mario draws each frame of a sprite on a quad of its raster's size, and the frames between drew
                       the new frame on a quad sized between the two, a walking Mario wider or narrower than the frames
                       on both sides in 33 of about 370 frames of a 60 Hz dump of its attract demo; with this, none.
                       A game that gives matrix IDs or asks for vertex interpolation is untouched. In a block of its own at
                       matchTransform's end, after the extended GBI's interpolation and the texture coordinates', whose
                       lines Wave Race 64's and Conker's Bad Fur Day's own rt64 patches change or have as context. Every
                       build
rt64 4550e10,          RT64_STRETCH_SCREEN_COVERS: a call of at most 8 triangles, each wholly in front of a
d3f2a5e                perspective camera and within the viewport's guard band, that between them hold the viewport's
                       four corners is a screen cover, and in a viewport widened to the picture it is stretched across
                       it as a rect that spans the scissor's width is, so a plate or fade a game draws in 3D sized to
                       the 4:3 screen still covers a wide picture (Donald Duck: Goin' Quackers' newscast opens behind
                       a grey stone plate, the scene showing past its sides). Off on a desktop build, on with
                       Emscripten. Its renderer change is beside the perspective case alone, not in the block that
                       widens a viewport, where games' own rt64 patches change it
rt64 a70046c,          a transform is paired with one of the frame before also by how far apart their scales are
6e8aa22                (each axis's length ratio, as a log), beside their places and orientations, so parts of one
                       object drawn at one place and orientation and only scaled apart no longer tie and get paired
                       across, the frames between drawing one part toward another's size and place (Donald Duck:
                       Goin' Quackers' outfit machine drew its body over its lid at 120 Hz). Every build: it was
                       RT64_MATCH_SCALES, off on a desktop build, which every recomp building the fork would turn on
rt64 24fc22f,          a scene whose camera isn't finite pairs only with another such scene from one game frame to the
d4658b8                next, never with one that is: its NaN difference to every scene left the sort of scene pairs
                       with no order, so a real scene could be paired with the frame before's shadow camera while its
                       own match was free (Dinosaur Planet's opening flight, about 6 times in 90 s). Every build
rt64 3fb48ed           a tile copy from a 4-bit framebuffer takes a pixel as one byte, two pixels to it, as an 8-bit
                       one is, not 0 bytes, on every build: makeFramebufferTile divided by it and trapped (Dinosaur
                       Planet's desktop build in Dragon Rock's Skeetla fight, its memory already corrupt there)
rt64 f81e9cb,          a framebuffer starts its read buffer history over before each upload of its RAM, in the check of
6655470, 7edd8f3       RAM before a list and at a VI alike, unless a render to RAM is still to be read back from it:
                       written by the CPU and never drawn into, it took a new entry (two buffers of its size, and on
                       the web a copy of its bytes) at every check: Dinosaur Planet's page grew its heap 9 MB a second
                       until it aborted (Aborted(OOM)) about 140 s in, and its desktop build its video memory about
                       20 MB a second. Every build
rt64 d49a689,          RT64_GAME_FRAME_WORKLOADS: the framebuffer a VI shows is the one at its origin where none is a
ce2e0d3, 2516769       row before it (VI::fbAddress()'s estimate, libultra's modes' origin) and one of the VI's width
                       and size is at the origin: Turok 3's own VI mode puts the origin at the framebuffer's start, no
                       workload drew what the VI showed, and each game frame was held to its limit, four of the game's
                       frames shown as one, 7.5 a second with all its shaders built (always on with Emscripten). Taken
                       where it is used, off the lines Jet Force Gemini's and DKR-R's rt64 patches change, so theirs
                       apply as they are
rt64 f5afe59,          the framebuffer at a VI's origin (d49a689) is the one presented too, on every build: the present
a6eca00                thread looked a row before it, found none for Turok 2's high resolution modes and Turok 3's, and
                       showed the VI's RAM at 1x, never wider than 4:3, with nothing interpolated or skipped to.
                       FramebufferManager::shownAddress() is the one lookup, for the present, its skip-buffering
                       history, early presents, the CPU's writes to the shown framebuffer and the workload queue. The
                       present's is taken on a line after the one Jet Force Gemini's rt64 patch has as context
rt64 4343d10,          the VI shows the rows its framebuffer was drawn to, on every build: VI::fbSize() estimates the
bf2d7fb, 9a263fb       height from the VI's lines, two rows more, to a multiple of four, and Turok 3's own VI mode
                       (220.5 lines of a 284-wide framebuffer whose origin is its start) came to 224 where the game
                       draws 222, so the present spread two rows never drawn over the window's bottom, 6 black rows of
                       720 under Expand. FramebufferManager::shownSize() cuts the estimate to the most rows drawn since
                       the framebuffer took its width and size, never below the VI's lines, and State::updateScreen()
                       puts it on the VI it hands on (VI::shownHeight, which fbSize() returns), so the present and the
                       workload's viFbSize (its resolution scale and aspect ratio) read it alike, off the lines the
                       game ports' own rt64 patches change. A game that draws its framebuffer to the estimate keeps it
                       (libultra's 320x240 modes)
rt64 9b14961,          the present holds the workload mutex while it uses an interpolated frame's own target (without
b1d62e4                MSAA, or with one frame), as for a frame with none interpolated, and lets it go once that frame
                       is drawn, before it waits for an interpolated one: unheld, the workload thread's
                       RenderTarget::resize() freed the textures the present had just taken, and Turok 1's page stopped
                       once in Firefox on 'indirect call to null' in plume::DTTexture::get() as its game was let go
                       after the boot shaders. Taken off the lines Jet Force Gemini's rt64 patch and Pokémon Snap's
                       rt64 change, so theirs apply as they are. Every build
N64Recomp d6441f7,     RECOMP_KUSEG_WINDOW, for a recomp whose code runs from TLB-mapped (KUSEG) addresses and
N64ModernRuntime       reads its strings, tables and constants through them (the Turok games, from 0x00200400): on the
007b675                web its loads and stores and TO_PTR map KUSEG's first 16 MB into a window librecomp allocates
                       right after kseg0's 512 MB, where wasm32's pointers wrapped them into the heap, a KUSEG address
                       past it wrapped inside it. recomp::make_kuseg_accessible opens a range, natively by committing
                       or mprotect-ing the reserved pages 2 GB past rdram. Without the define a page compiles to the
                       same code (docs/porting.md, Building with Emscripten)
rt64 dea05ba           a coordinate with an extended origin on the right half (a gEXSetRectAlign rect's edge, a
                       G_EX_ORIGIN_RIGHT scissor's) snaps up to the centered picture's grid of whole N64 pixels, toward
                       its own edge, as one on the left half snaps down: snapped down, the window's right edge fell 1-2
                       pixels short where the width isn't on that grid (1280x720: 1278), and Turok 3's cutscene bars let
                       the scene through the window's last two columns. Every build
N64ModernRuntime       ULTRAMODERN_YIELDS_END_QUEUED_GRAPHICS: a yield the game asks of a graphics task still queued
684377c 82f39c1        for the renderer sends the task's RSP done at once, and the graphics thread sends none as it
2fe2d6e 6264916        takes the task. Ignored, a yield went unanswered until the renderer got to the task, and Beetle
                       Adventure Racing's scheduler took one unanswered at the next VI for a hung RSP and sent itself
                       the RSP's and RDP's done: lists counted done before RT64 read them, RT64 ran from one into data
                       loaded since until the page ran out of memory, or the scheduler's thread queues broke. With
                       render to RAM's late copy it came 33 times in a play, and the page never reached a race. A
                       game that reuses a list's buffer once the RSP is done can't take the early done, and its page
                       takes the define out: Rage Wars', and Turok 2's and Turok 3's (their CMakeLists.txt), which
                       ran out of memory or stopped drawing in their first level from v0.192.0
rt64 32e204c           the RAM of the framebuffer a VI shows changed to what render to RAM copied into it is no present
                       and no frame of its own (VIHistory::pushFactor), as with render to RAM off: Turok 2's second list
                       a frame draws into the framebuffer already shown, and its exact copy, landing a VI after the
                       swap, made each game frame two, the second of one VI, so RT64 timed its levels at 30 as 60 and
                       drew nothing between them (docs/findings.md, A game at 30, uncapped). Each framebuffer says
                       whether its RAM hash is render to RAM's or the CPU's (Framebuffer::RAMHashCopied)
plume 4381169,         WebGPU: in Firefox too a compute pipeline is built for its predicted layout before its first
rt64 fb507fc           dispatch, with createComputePipeline at the device's next submission after it is made (RT64's: at
                       the launcher), since a shader made after it can change that layout; built at its first dispatch,
                       Firefox's GPU process compiled it in line, and Dinosaur Planet's render-to-RAM copy and sound
                       waited behind RT64's RSP pipelines as its first 3D drew (docs/findings.md, Compute pipelines
                       built at their first dispatch)
rt64 1589517           with Emscripten a framebuffer's RAM stored into a workload (every RDRAM check stores every
                       framebuffer RT64 knows) shares the bytes of its last store, in any workload, when they match:
                       each of RT64_GAME_FRAME_WORKLOADS's 64 kept its own copies at 1.5 times its most, and Rogue
                       Squadron's eight 640x480 framebuffers took 450 MB of its heap that way and ran it out at its
                       first mission (docs/findings.md, Memory). A desktop build keeps a buffer a workload, as before
plume a8e74eb,         Vulkan: no descriptor indexing on Mesa's lavapipe (Mesa's vendor ID), so RT64 binds each draw's
rt64 038d240           textures as on WebGPU: lavapipe miscompiled the raster shaders' non-uniformly indexed texture
                       array and crashed every recomp's Linux build seconds into its game (docs/findings.md, A desktop
                       build on Mesa's lavapipe). Desktop only
rt64 c5ced59,          where pipelines build in line with the browser's other GPU work (Firefox), the prebuilt list's
N64ModernRuntime       boot section is built before the game's code first runs, so before its first sound:
e9d688a,               librecomp's wait_for_game_started() calls ultramodern::renderer::prepare_for_game(), which has
RecompFrontend d143d0a the graphics thread run the renderer's (RecompFrontend's, and this repo's renderer/), RT64's
                       Application::prepareForGame(): the draw of nothing that resolves the pipelines' layout, section
                       0's round, and a round trip on the device. Built at the game's first frame, the boot stopped
                       the game with its sound started, 0.1-11.7 s of the first 10 s of sound lost on 37 pages of 38
                       (docs/findings.md, Firefox's boot wait and the first sound). Chrome waits for nothing there.
                       Web only
N64ModernRuntime       ULTRAMODERN_VIS_WAIT_FOR_RENDERER's stall is two VIs (30 ms), not 100 ms: the 100 ms left a game
d405b65 497dab9        six VIs behind every list that took about that long, and Paper Mario's page in Firefox, hidden on
                       a busy host, its lists 50-230 ms each, freed what one pointed at as its intro handed over to its
                       demo and trapped in its heap allocator or stopped drawing (docs/findings.md, Memory). d405b65
                       held VIs while a graphics task was unfinished for two VIs, counted in submit_rsp_task and
                       dp_complete, lines five game forks' runtimes change; 497dab9 puts those back and shortens the
                       stall instead. Web only
plume 0ac34ab,         WebGPU: where the device builds pipelines in line (Firefox), a draw of nothing builds the bound
rt64 77e98da           pipeline for the layout it resolves, as a draw would, so RT64's warm-up in prepareForGame() has
                       Firefox compile the ubershader's 245 KB shaders before the game starts; it built nothing there,
                       and the game's first draw with the ubershader built it in line with the game's sound running
                       (docs/findings.md, Compute pipelines built at their first dispatch). Chrome is as it was
rt64 edd5da8           a hidden page draws no interpolated frames, only its game's own: it presents none, so nothing
                       held the workload thread to the presents in flight, and the frames for every slot of the
                       display's rate went to the GPU unseen. Firefox queued what a busy GPU couldn't finish, its GPU
                       process grew to 9-21 GB while hidden and the page drew nothing for 25-60 s after it was shown
                       (docs/findings.md, A page in a hidden tab). Web only
RecompFrontend ebd361b RECOMPINPUT_PADS_IN_ORDER: a pad takes a port as it connects, the lowest no connected pad holds,
                       and keeps it while connected, as in a console's socket: each pad's port was its place among
                       SDL's instance ids, which rise with each connection, so a pad pulled out and plugged in again
                       went last and the pads after its old port moved up one (two stand-in pads on a page: the first
                       plugged in again played port 2, the second port 1). get_detected_controller_count() counts up
                       to the highest port held, so a pad past an empty port still plays
RecompFrontend 9fc3d68 RECOMPINPUT_RECONNECT_PLAYERS: a controller plugged in again goes back to the player who had it,
                       the one whose controller is detached and of the same GUID hash (players.cpp,
                       reconnect_player_controller): a player kept the SDL controller that went and read nothing until
                       players were assigned again. Rush 2049's runtime patch RecompFrontend-0004 did the same; this
                       sits apart from its lines, so it still applies over this until Rush 2049 drops it
RecompFrontend 74eb087 a pad plugged in again rumbles itself: a joystick found its gamepad as the k-th of its name in
                       the browser's order for the k-th joystick of the name by instance id, so one plugged in again
                       at a lower place than an older pad of its model found that pad's gamepad, and both players'
                       rumble went to one pad; the rank is now taken among the gamepads and joysticks no connected
                       joystick has matched yet. Web only
RecompFrontend 9753051 9fc3d68's reconnect_player_controller declared in a players namespace of its own after
                       players.h's includes: beside the namespace's first line it conflicted in apply.cmake's
                       three-way merge into a RecompFrontend whose header is formatted otherwise (1080 Snowboarding's)
rt64 aabee0e, 2eb3bbd  the workload thread puts the color images a frame draws (colorImageAddressVector) in for the
                       present once the frame's first display frame is drawn, not as it begins the frame: SkipBuffering's
                       present, which waits only for the workload that drew the VI's framebuffer with
                       RT64_GAME_FRAME_WORKLOADS (e4f59dc), showed one the frame was still drawing. Turok 2's desktop
                       build, its map (Tab) drawn in a second workload after the level: 10-13 of ~300 frames captured
                       with the map open lacked it in each of three plays, interpolated or not; 0 of 666 in two plays
                       after (0 of 1,199 in four with aabee0e). 2eb3bbd drops aabee0e's locked copy in the present and the set's removal, which met game
                       forks' own rt64 lines (Beetle's, DKR's, Rogue Squadron's)
rt64 dc57749           without render to RAM, a list that ends at its full sync tells the game its RDP is done once its
                       tiles are loaded, before RT64's uploads, their wait and the submission, as 1c9e639 does for the
                       late copy; a desktop build (no rdpDone) is unchanged
N64ModernRuntime       ULTRAMODERN_VIS_WAIT_FOR_RENDERER holds no VI once the renderer has told the game the list in hand
e3e2d06                is done (renderer::rdp_done_pending): the game's clock and its sound go on through RT64's own
                       waits (docs/findings.md, A page in a hidden tab)
RecompFrontend 7021771 rdp_done's comment says RT64 sends it early with render to RAM off too
rt64 81c9893           render to RAM's late copy is dropped for the CPU's writes only where the copy writes, its rows
                       from the drawn rect's top, not from the framebuffer's start: Perfect Dark's split screen points
                       the bottom player's depth image half a screen before the z-buffer, over the players' structs
                       the game writes every tick, and in a two-player match that player's depth rows were dropped in
                       about one list of five (~250 times in 40 s)
rt64 04dc9cf           RT64_KEEP_THIN_RECTS: Fix LR with Scissor leaves a rect one pixel tall or wide as the game drew
                       it, not stretched to the scissor's edge. Perfect Dark copies the framebuffer back a row at a
                       time for its motion blur and night vision, and its second to last row, a pixel above the view's
                       bottom, was stretched over the last row, which then read TMEM's next line: green and purple
                       specks every 32 pixels above the cutscenes' bottom bar, at any resolution. Its desktop build,
                       the blur forced to its strongest in Defection, showed them in all 20 captures, and with this in
                       none. Its page drew none either way: there the row is drawn from a tile copy that repeats it
rt64 2ae34d1           the present draws a framebuffer's rows before the VI's origin (VI::rowsBeforeOrigin(): one in
                       libultra's modes, none where the framebuffer is at the origin) as the origin's row, in the VI
                       shader: a console never shows them, and F-Zero X keeps an arena's first bytes at the start of its
                       third framebuffer, a dark-blue block at the window's top-left on its title screen. 0e21bce moves
                       its lines to the start of their structs and blocks, clear of game forks' own rt64 lines (Snap's,
                       JFG's, 1080's, Rogue Squadron's, THPS2's, Beetle's, PaxDino's, WWF's)
plume 1b17a80          D3D12 and Vulkan say isLost() too: a D3D12 device once GetDeviceRemovedReason() isn't S_OK, a
                       Vulkan device once a submit, fence wait, acquire or present returned VK_ERROR_DEVICE_LOST, each
                       logged once with its reason; a removed D3D12 device's buffers map to nullptr, and its fence and
                       present waits give up. PLUME_LOSE_DEVICE_AFTER=<s> makes the first device asked lost that many
                       seconds on, to test it (plume_lost_device_test.h)
rt64 f23e682           a lost device is replaced on a desktop build too (Application::replaceLostDevice(), the window
                       and file dialogs kept), and every map() of RT64's that returns null is skipped, not written
                       through: a Windows player's Rush 2049 crashed after ~130 s in two buffer uploader threads writing
                       to address 0, as a removed D3D12 device's buffers map. Rush 2049's desktop build, its device
                       lost by PLUME_LOSE_DEVICE_AFTER in the attract demo and in a race, went on with the right picture
RecompFrontend aeb4157 the menus' replace device hook on a desktop build too, and their buffers written into a CPU
                       stand-in where a lost device's map to nothing
rt64 971496a           on the web a workload slot's framebuffer pairs, projections and game calls are trimmed to about
                       what its last use needed (Workload::trimFramebufferPairs()): kept at the most any use made them,
                       Mario Tennis' many small images a frame grew its heap ~1 MB a second, to Aborted(OOM) 328 s into
                       a Firefox play at 3840x2000; with it the heap held flat from its third minute. 93460c6 moves
                       its declaration beside reset(), clear of Conker's own rt64 lines
plume 027a043          D3D12: what a removed device's failed creations left without an object (a buffer, texture, query
                       heap or pipeline) is skipped wherever it is used until the device is replaced: setName(), unmap(),
                       barriers, copies, resolves, buffer views, root descriptors, timestamps, pipelines set, and a query
                       pool's results read 0. A Windows player's Rush 2049 still crashed after DXGI_ERROR_DEVICE_HUNG, in
                       the GPU timings' query results and naming a new texture. An adapter whose device comes back
                       removed (something made on it still alive) is passed over, and PLUME_LOSE_DEVICE_AFTER makes a
                       D3D12 device's buffers, textures and query heaps fail to be made once it is lost, as a removed one's
                       do. dba025e moves the query pool's and the region copy's checks clear of game forks' own plume lines
plume 2a3ab28          plume_device_thread: an upload buffer's unmap of half the buffer or less queues only the range
                       written, and frees the caller's copy of the whole buffer at once: RT64 writes a few KB at a time
                       into an upload buffer of 15.5 MB, and while the page's thread was behind each queued unmap held
                       another 15.5 MB, 39 of them (578 MB) at once on Mario Tennis' page in Firefox at 3840x2000, which
                       ran its heap out (Aborted(OOM)) 430-640 s into a match
rt64 c1000a7           RT64_EXACT_PRIM_DEPTH: a G_ZS_PRIM triangle through a perspective or orthographic projection
                       is drawn with a viewport depth range of no height at its prim depth, so its depth is exactly
                       that, as on a console, not the vertex shader's primDepth * w an ulp off after the divide: Mario
                       Tennis' players' shadows (each model drawn again flat, under a strict depth test that lets only
                       its first triangle over a pixel darken it) darkened some pixels twice at a high resolution.
                       Decals and copy mode keep the whole range (a prebuilt decal on WebGPU writes its depth bounds,
                       which the range would clamp). Mario Tennis' own RT64 patch did this first
rt64 2fb4862 c0d27e5   RT64_EXACT_PRIM_DEPTH's lines moved among the web's own (beside a draw's pipeline, just before
                       a draw), clear of the lines game forks patch (a pause screen's scissor, water, car reflections, a
                       draw trace)
rt64 1f14ebb           on the web the workload thread starts no interpolated frame while the game's list is in its full
                       sync (State's ListGPUWait), for 50 ms at most: the sync's waits for the device thread (a readback
                       of a sync to RAM or of the late copy, a buffer made as the draw data grows) wait for every WebGPU
                       call sent before them, so they waited for every interpolated frame drawn meanwhile. Mario Tennis'
                       page, which syncs to RAM in each list, uncapped drew 12-22 of them a game frame and each list
                       waited 30-90 ms behind them: its matches played at 11-16 game frames a second against their 30,
                       and its sound ran short
rt64 2f08dd3           that wait lasts 200 ms at most (InterpolatedListWaitMs): a sync's own readbacks take what the
                       list's draws cost the GPU, which grows with the canvas, and Mario Tennis' took 20-40 ms a list at
                       3840x2000 (100-150 in its heaviest scenes), capped too. With 50 ms the wait ran out in most of
                       them there, and in a twentieth at 1256x645, and the frames started then held the sync's later
                       readbacks again: its match uncapped at 3840x2000 played at 19-20 game frames a second, against 24
                       with 200 and 25-26 capped (9 without the wait)
rt64 e0efea6           the same wait in lines of the web's own, so the game forks' own RT64 patches apply over it: a
                       ListGPUWait is SharedQueueResources' and lives to State::fullSync()'s end, and the wait comes
                       after a frame is drawn, before the next interpolated one
rt64 07bce94           GBI_RDP::fullSync() holds that ListGPUWait around State::fullSync(), whose start Rush 2049's own
                       RT64 patch adds to
rt64 baf5152           after that wait the frame loop's own skips go on as they are (the time check, and the rest of a
                       workload's frames once a newer one comes), since WWF No Mercy's RT64 patch keeps its own: at most
                       one frame of the older workload more
rt64 a365318           the list's full sync ends as State::advanceWorkload() queues its workload (listInFullSync), not
                       when GBI_RDP::fullSync()'s call returns: the queueing waits for the workload thread when the queue
                       is full, and that thread waited for the sync to end, so each list waited out the 200 ms (Mario
                       Tennis' match at 9-28 game frames a second with 07bce94)
plume 307d210          D3D12: a swap chain's resize() releases only the back buffers it has, and returns false for one
                       whose creation failed: a removed device's Present() fails, the present thread resizes the swap
                       chain, ResizeBuffers() fails and leaves it without buffers, and the next present's resize, before
                       the screen update replaces the device, released them again. A Windows player's Rush 2049 crashed
                       there on the present thread with 027a043 in. PLUME_LOSE_DEVICE_AFTER makes a lost D3D12 device's
                       presents and resizes fail too, as a removed one's do
rt64 b12ecad           RT64_SKIP_CAMERA_CUTS: a perspective camera with no matrix group of the game's own that turned
                       more than 45 degrees in a game frame, or whose eye jumped more than 8 near plane distances and 4
                       times its last step, cut to another shot, and neither it nor its scene's transforms pair across
                       the cut: Mario Golf's cuts from the golfer to the ball drew its trees stretched to several times
                       their height for a frame
rt64 eda3964           RT64_SKIP_PLACE_SWAPS: no pair of transforms at two places that both frames drew something at
                       (a world matrix translation's exact bits), since both stood still and the pair trades one object
                       for another: Mario Golf draws its trees in another order or call each frame, and its flyovers drew
                       them out on the fairway every other frame, and jumping about as a shot was aimed
rt64 8314128           that check filters the gathered candidates after the loop, and places compare as floats, without
                       <cstring>: Jet Force Gemini's and Pokemon Snap's own RT64 patches change the loop's lines and the
                       includes, and didn't apply over eda3964
rt64 99876c6           with Emscripten, a tile larger than the framebuffer block loaded at its TMEM address samples the
                       block's tile copy (checkLeadingTileCopy()), fullSync() checking by the call's texcoords that it
                       fits, as for a row's (rt64 9b87e67; rowTileCopy is texcoordTileCopy): Mario Tennis draws 31
                       rectangles a list through a 32x32 tile over a 16x16 block, and each waited for a sync to RAM
rt64 e102359           with Emscripten, a load asks no sync from a framebuffer no pair of the list has drawn (its
                       maxHeight 0): the overlap test took its empty range as reaching a load that begins below it, as
                       Mario Tennis' palette loads do 15-30 times a list in its heaviest scenes
rt64 566092b           RT64_INTERPOLATE_RECT_SCROLLS: a texrect pairs with the frame before's that drew the same rect,
                       scale and tiles with the same TMEM hashes, and a texture that only scrolled inside it, by under
                       a quarter of what it spans, slides there in the frames between, as a 3D draw's scroll does:
                       Mario Golf turns the far hills behind its courses, texrect strips, by their texcoords, and they
                       stepped a game frame at a time against the interpolated trees
rt64 c7a0ac4           the rects pair before matchScenes(), leaving the lines after it as they were: Jet Force
                       Gemini's own RT64 patch adds its shadow tiles' slide there, and didn't apply over 566092b
rt64 54e47fb           the rects pair at the end of match(), away from the lines around matchScenes(): Rush 2049's
                       split-screen matching rewrites those before it, and its and Rogue Squadron's own RT64 changes
                       didn't apply over c7a0ac4
rt64 91a3cca           RT64_EXPAND_SCREEN_VERTICES: a screen x a game writes into a vertex (G_MODIFYVTX's XYSCREEN) is
                       scaled toward its viewport's centre as its projection's x is for Aspect Ratio Expand: Mario
                       Golf writes its pin's flagstick this way, which stood away from the hole and its marker in a
                       picture wider than 4:3
rt64 e81b6e4           RT64_EXPAND_SCREEN_VERTICES keeps its scales and scaled copy in the projection processor, recorded
                       after a projection's view-projection and used at the start of upload(): beside the transforms and
                       projRatioScale, Rush 2049's, Jet Force Gemini's, Conker's, Pokemon Snap's and WWF No Mercy's own
                       RT64 changes didn't apply over 91a3cca
rt64 1682468           RT64_EXPAND_SCREEN_VERTICES reads each projection's scale in upload() from the projections
                       DrawData holds, its x column's length over its y column's against the game's, and leaves
                       processScene() as upstream has it: Conker's, Dinosaur Planet's, Banjo-Tooie's and 1080
                       Snowboarding's own RT64 changes didn't apply over e81b6e4
plume b7285f9          Vulkan: copyTextureRegion() reads a texture back into a buffer's placed footprint
                       (vkCmdCopyImageToBuffer), as D3D12's does: only the buffer to texture copy was there, and a
                       texture to buffer copy read a null texture. RT64_FRAME_DUMP reads its frames back so
rt64 cf8b2e0           RT64_FRAME_DUMP=<dir> (and RT64_FRAME_DUMP_SECONDS=<from>-<to>): every presented frame, read back
                       from its color target, and each workload's perspective triangles counted by where across the view
                       they lie, to check flicker, interpolation and culling at the 4:3 sides
                       by machine. Nothing runs without the variable
rt64 95004d7           RT64_FRAME_DUMP's work all in rt64_frame_dump.h, called from one line after the present's render
                       hook (a frame read back, handed on at the next present) and one in drawIndexedTri() (the
                       workload it draws into), its header through rt64_present_queue.h: Rush 2049's, Conker's, Diddy
                       Kong Racing's and Jet Force Gemini's own RT64 changes didn't apply over cf8b2e0
plume f75d150          Vulkan's texture to buffer copy first in copyTextureRegion(), returning: Pokemon Snap's own plume
                       has one where b7285f9's was, and didn't apply over it
rt64 0601ec1           plume-web f75d150
plume 8b27cc9          D3D12: copyTextureRegion() into a buffer's placed footprint sets no sample positions: it read
                       the missing destination texture's, so RT64_FRAME_DUMP crashed a desktop build on D3D12 at its
                       first present (reading 0x6C)
rt64 f5da0cc           plume-web 8b27cc9
rt64 2067ad0           RT64_FRAME_DUMP makes its folder if it isn't there
plume ccc49b1          8b27cc9's fix in setSamplePositions() (a null texture resets the positions), copyTextureRegion()
                       as upstream has it: Space Station Silicon Valley's, Tony Hawk's Pro Skater 2's and Rogue
                       Squadron's own plumes change the lines around its call, and didn't apply over 8b27cc9
rt64 bf664d2           plume-web ccc49b1
plume 391d08e          ccc49b1's lines word for word as Pokemon Snap's own plume has them, which makes the same change
                       with a comment of its own and conflicted over it
rt64 02eadb3           plume-web 391d08e
plume ae6b16e          D3D12: a device's D3D12MA allocator (after its upload pool) and a command list's queried
                       interfaces are released, so an ended device is gone: it stayed alive with 20+ references, and
                       D3D12CreateDevice gave the removed device back, so after a TDR the adapter was passed over and
                       the game fell back to Vulkan. A device that ends with references left says so
plume 3f80df3          PLUME_LOSE_DEVICES=<n>: the first n devices are lost (PLUME_LOSE_DEVICE_AFTER seconds after each
                       is first asked), to test a replacement that is lost too
plume 395aeb2          D3D12: the target (RTV and DSV) descriptor heaps go before the device's release, so it ends with
                       no references left
rt64 49684c3           A desktop build's device lost within 60 s of replacing a lost one, or a replacement that can't
                       be set up, ends the game with a message box saying why and what may help, not a loop of new
                       devices behind a frozen picture (Rush 2049 on a GPU that hung). The web is unchanged;
                       plume-web 395aeb2
plume e653ee2          D3D12: ae6b16e's allocator release in ~D3D12Device(), before release(): Pokemon Snap's own plume
                       releases its pipeline library at the top of release(), and didn't apply over ae6b16e's there
rt64 ba8d2cc           plume-web e653ee2
plume 0234289          D3D12: a clear of a target whose texture couldn't be made is skipped, and a draw, dispatch or ray
                       dispatch with a pipeline that couldn't (027a043's list lacked both): AMD's driver reads the
                       texture of the view it clears, and a Windows player's Mario Party Trinity crashed in amdxc64.dll,
                       reading address 8, before its hung device (DXGI_ERROR_DEVICE_HUNG) could be replaced
rt64 1f58190           With the graphics API on Automatic, a D3D12 device lost within 60 s of being made, the first
                       included, is replaced by a Vulkan one, and the GPU and its driver version are written to
                       rt64-d3d12-lost.txt in the user folder: the next start takes Vulkan from the beginning, until the
                       driver changes. That player's GPU hung in the first frames of every run, and a second D3D12
                       device would have ended in 49684c3's message box. D3D12 chosen in the settings is kept, and a
                       replacement lost within 60 s still ends the game. A test with PLUME_LOSE_DEVICE_AFTER under 60 on
                       Automatic writes the file too: delete it after; plume-web 0234289. 62eb1a2, 123247b and 92f8dc6
                       move its lines clear of game forks' own rt64 lines (PaxDino's, Snap's, Rogue Squadron's)
rt64 54e7fe3, 408b560  RT64_FREE_DISCARDED_TARGETS (rt64 51c3fdd) on by default on the desktop too, still settable:
                       a desktop build kept a target for every framebuffer address its game drew to, Perfect Dark's
                       about 65-120 MB of memory and as much video memory a mission, never given back. 54e7fe3 also
                       changed 308 files' line endings, which 408b560 puts back byte for byte
rt64 2d2db0c           RT64_INTERPOLATE_RECT_SCROLLS: a texrect with none of the frame before's at its place pairs
                       with the nearest that drew the same textures at the same size and scale less than its longer
                       side away, and is drawn between where it stood and where it is: Mario Golf moves its far hills'
                       strips as the camera pitches (4-10 px a game frame following the ball), and they still stepped
                       a game frame at a time against the interpolated trees
rt64 d798d28           a moved rect's offset is added to its screen offset after the lines that place it, DrawParams'
                       fields follow curWorkload and rectMoves is first in WorkloadMap: Conker's, Pokemon Snap's, 1080
                       Snowboarding's, Rogue Squadron's and Rush 2049's own RT64 changes didn't apply over 2d2db0c
rt64 ae0a708           a rect's or scissor's edge within a thousandth of a pixel of a whole one is on it: a 16:9
                       window's ratio of 0.75000006 put Mario Golf's 4:3 scissor's left edge on 367.99994 of 2560,
                       floored to 367, and its menu's sea was drawn a column into the black border
rt64 a17b46a           RT64_INTERPOLATE_RECT_SCROLLS: a paired rect that moved and whose texture jumped (its
                       texcoords moved its whole span) is still drawn between where it stood and where it is: Mario
                       Golf's pin marker, four frames side by side in one tile, turns a frame every four game frames,
                       and stood still a present each time while the course panned on
rt64 952d327           RT64_INTERPOLATE_RECT_SCROLLS: a rect resized with an edge held (one edge each way stayed, the
                       other moved less than a quarter of its side) pairs last, and each edge is drawn between where
                       it was and where it is: Mario Golf's hills end in a tall rect whose bottom stays at the
                       picture's edge, and the strip above it, drawn between, left a line of the sky across the hills
rt64 bf3943f           WORKLOAD_QUEUE_SIZE, the workload queue's 64 (4 without RT64_GAME_FRAME_WORKLOADS), set by a game
                       where it sets it, PUBLIC on the rt64 target: a game that draws a frame in one or two keeps 16
                       with a compile definition, where Rush 2049's page and DKR-R-web each patched the line
rt64 b24056f           RT64_SKIP_CAMERA_CUTS: the turn is the whole rotation between the cameras' axes (its cosine from
                       the trace, the three axes' cosines less 1, halved), so a roll about the way the camera looks
                       counts: Rush 2049's attract race cuts between overhead cameras by rolling the picture 86-180
                       degrees, and the frames between swung it round. Rush 2049 carried it as runtime-patches/rt64-0017
rt64 21ed4b9           RT64_SKIP_PLACE_SWAPS: nor a pair of a transform whose vertices are other than its candidate's of
                       the frame before, unless that one's were changing then (TransformMap's verticesStill, set in
                       matchTransform): a mesh that held still or had just come and has other vertices now is another
                       mesh drawn with the same call. Turok's levels are blocks, each a mesh that never changes, and one
                       that came into view or took another level of detail was drawn partway from the place of one that
                       left: slabs of cliff over the sky in Turok 1, the background through holes at the picture's edge
                       in Turok 2's Port of Adia. Turok puts its camera in the world matrices in places, so only the
                       meshes tell the blocks apart. A mesh that held still or had just come and then changes steps for
                       a frame
rt64 3c875ec           TransformMap's verticesStill moved after its rigidBody: WWF No Mercy's rt64 adds fields after
                       mapped, and a field there too was its three-way merge's conflict (wwf-patches). It does the same
rt64 5c90244           a scissor's left and right sides are on the pixel nearest them, as a rect's are and as its own
                       top and bottom were, not floored and ceiled: where the picture's scale left an x off a whole
                       pixel, the scissor took in a column on each side that a rect over the same x leaves out, and
                       Mario Golf's course showed in a line down each side of the black screen its closed iris wipe
                       draws in a wide window (x 8 on 56.9 of 2276). It takes in ae0a708's case
rt64 9ef2024           RT64_INTERPOLATE_SCREEN_VERTICES: a screen position a game writes into a vertex (G_MODIFYVTX's
                       XYSCREEN) is drawn between the game frame before's and its own, paired in the order the game
                       wrote them through one projection: Mario Golf writes four corners of its pin's flagstick, which
                       stood still on the screen a game frame at a time while the green moved under it, its foot
                       sliding across the cup and back, four frames a game frame at 120 Hz
rt64 a86c053           RT64_INTERPOLATE_SCREEN_VERTICES's function at the end of the projection processor, with no
                       include of its own: Banjo-Tooie's own RT64 changes add lines where 9ef2024 put it and its
                       include, and didn't apply over 9ef2024
rt64 ff78e32           RT64_INTERPOLATE_SCREEN_VERTICES's function after the camera's eye helpers, the file's end as
                       upstream has it: Beetle Adventure Racing's own RT64 changes end the file with a newline, and
                       didn't apply over a86c053
rt64 a00fdff           RT64_FRAME_DUMP reads back only the box of a present's color target the VI draws from, not the
                       whole target: the targets of the frames drawn between the game's are kept at the largest size
                       drawn, so Dinosaur Planet's at 1280x720 read 1692x960 and came out 564x320 beside the game's
                       640x360, with the boot logos' text past the picture, and their check failed 6 of 2027
rt64 9adecdf           RT64_FRAME_DUMP's sides.tsv counted the model matrices drawn wholly past the view's sides,
                       reverted by 4de3122: the count didn't tell a game that culls nothing by the window from one
                       culled to 4:3
rt64 f0da42b           a present that takes a game frame whose frames a present has shown presents nothing, and the
                       screen holds its last frame: the VI showing a frame again showed them all again, the frame
                       between the game's first, from targets the next game frame was already drawn into, so
                       Mario Golf's menus now and then showed a character with a forearm gone for one frame
rt64 ffc1447           f0da42b's shown at InterpolatedFrameCounters' end, past inUse, where Jet Force Gemini's own
                       field after skipped doesn't meet it
rt64 3f0181c           RT64_FRAME_DUMP_RATE=<Hz>, beside RT64_FRAME_DUMP: the swap chain's vsync off and its rate taken
                       as that one wherever RT64 sets it, so Framerate Display presents and interpolates at it whatever
                       the display's: a game of 60 on a 59-60 Hz display presented no frame between the game's, and
                       Perfect Dark's Defection dumped 0 of 2879, at Framerate Display and at Manual 120 alike
rt64 696a70d           RT64_FRAME_DUMP_RATE's swapChainCreated() after the swap chain's rate is first set, away from
                       createSwapChain(): Diddy Kong Racing's own RT64 change adds a check right after it, and didn't
                       apply over 3f0181c
rt64 4de3122           9adecdf (sides.tsv's count of model matrices drawn wholly past the view's sides) reverted: the
                       pin carries both, so nothing changes
rt64 9ed78c7           a framebuffer's pixels are shaped as the TV shows them (VI::pixelAspect(), from the VI's x and y
                       scales): the ratios the TV shows (the window's under Expand, Manual's targets) are divided by it,
                       and without black borders SD space is the framebuffer's width times it. Excitebike 64 draws at
                       512x240 (x scale 0x333), shown at 2.13:1 and widened from there; it is 4:3 now. A square
                       framebuffer's is 1, so every other game draws as before
N64ModernRuntime       an event no queue was set for (osSetEventMesg never called for it) sends nothing, as libultra's
d6eacda, d659ead       dispatch skips it: the thread that took a message with a null queue crashed reading its count.
                       Excitebike 64's scheduler sets no queue for OS_EVENT_SP, and its first RSP task crashed the game.
                       It is dropped in do_send, where every message reaches its queue in every runtime version
rt64 5e93849           RT64_TILE_COPY_TMEM_FALLBACK: a tile copy the call's texcoords reach past samples the tile's
                       texture from TMEM, not the empty texture its copy's ID got as a TMEM hash, so Mario Golf's Ring
                       Shot rings, which sample a map of the scene the game redraws only in part each frame, no longer
                       drew solid black now and then
rt64 1ac724a           RT64_INTERPOLATE_RECT_SCROLLS: rects pair by their places and sizes as the game drew them, before
                       the enhancement that moves an edge within a pixel of the scissor's onto it (rect.fixRectLR):
                       Mario Golf's credits draw each glyph and its shadow a pixel aside, and as a line came in at the
                       bottom the two swapped sizes there, the glyph paired with the shadow, and every other present
                       drew the line a pixel to the right
rt64 0571b69           RT64_INTERPOLATE_RECT_SCROLLS: a resized rect whose edges both moved the same way, less than its
                       side and a pixel apart at most, pairs and has each edge drawn between: a sprite drawn in strips
                       with edges on whole pixels (Mario Golf's menus scaled to fill the window) had a strip a pixel
                       taller in one frame than the next, drawn unpaired where the game put it while the strips beside
                       it were drawn between, and a line of sky crossed the bobbing MAIN MENU sign in 19 of 484 frames
rt64 55cb360, c8742c7  1ac724a's gameRect declared after the scissor's fields, with no reset, and set where drawRect()
                       takes the draw call: Jet Force Gemini's, SSSV's and Beetle Adventure Racing's own RT64 changes
                       touch the lines beside rect where it was, and the lines after loadDrawState()
rt64 8868f0d           RT64_INTERPOLATE_RECT_SCROLLS: a strip cut at an edge it holds (one edge stayed, the other moved
                       less than its longer side, and its texels moved with that edge) pairs, its texture sliding by
                       its step: Mario Golf's hills that cross the top of the picture are cut there, the strip a few
                       rows high and its texcoord stepping a row as its bottom moves a pixel, and unpaired it showed a
                       line of sky under it and its hills aside of those below in the frames between as the camera
                       panned the Mini-Golf flyover (a sky seam across up to 29% of the width, then none)
plume 0f99478          WebGPU: after a READBACK map is cancelled (a threaded build's copy into a buffer whose map was
                       still in flight), the next map is made a task later: emdawnwebgpu's rejection of the cancelled
                       map, run after the current task, dropped the new map's state, so reading it threw a TypeError
                       in emwgpuBufferGetConstMappedRange and the buffer stayed mapped, every later submission copying
                       into it failing. Super Smash Bros.' page hit it as a battle ended, under a busy GPU
rt64 59781ef           plume-web 0f99478
rt64 8fb97c6           rt64_frame_dump.h's header says what the dump is for and names no checker: a comment only
rt64 55f42a3           RT64_INTERPOLATE_RECT_SCROLLS: a rect cut at an edge it holds that changed size keeps its
                       texels a pixel in the frames between, its texture scaled and its corners placed so the texel at
                       the moving edge is this frame's (shifts and corners interpolated): Mario Golf opens Course Select
                       by moving Play Modes' halves out 12 pixels a side, each cut by the screen's edge, and a half was
                       stretched toward that edge and past where the next game frame puts it (frame_check: 8 frames
                       unlike both neighbours in the 0.4 s it takes)
rt64 e102336           RT64_INTERPOLATE_RECT_SCROLLS: a look-alike of the same size farther than a rect's shorter side
                       is passed over when one of another size with the same textures lies nearer, the rect itself cut
                       to that size: Mario Golf's save menu slides three slots of one wooden strip off the screen's
                       left edge a frame or two apart, each cut there, and a slot's strip paired with the slot above's,
                       cut to the same width a frame before, so its wood jumped between the slots
rt64 602dcd2           RT64_INTERPOLATE_RECT_SCROLLS: a rect drawn in the same place in both frames' order of rects
                       (the same textures at the same scale, call by call, from the start and from the end) pairs with
                       that one alone, moved less than its size, or with none: Mario Golf's save menu slides each slot's
                       text off faster than a glyph's size a frame, and a glyph paired with the same letter of another
                       word or with its shadow, so the frames between drew "There is no saved data" as "Ther eis nos
                       aved dta". Where the frames drew a different number of rects and the look repeats where one came
                       or went, the rects both runs reach pair as before
rt64 9a1d37a           RT64_INTERPOLATE_RECT_SCROLLS: a rect whose own moved pairs by place first when another rect of
                       this frame stands in its own's place with its look: the same sprites drawn in the same places in
                       another order paired crosswise with their owns, drawn swapping places in the frames between
rt64 5cbf5ff           RT64_GAME_FRAME_WORKLOADS: a frame ends once it has drawn a framebuffer the VI shows, in as many
                       workloads that draw as the frame before, where the frame before ended only at the next one's
                       first workload (`?frame-log`'s end=drawn): Turok 2 queues a frame's present after its next frame
                       begins, so every frame ended there and was drawn a game frame late, and a turn on the stick
                       reached the picture 170 ms (median) after the game had turned its yaw, 150 ms with it. A frame
                       with more workloads is cut there, its rest drawn as the frame after it, as at a wait
rt64 cf8bba7           RT64_INTERPOLATE_RECT_SCROLLS: a strip still unpaired that adjoins one whose texture slid,
                       across the same columns with the same texcoord there, slides with it: a panorama's strip lying
                       wholly past the screen's edge is an empty rect the RDP drops, so the one that has just come in
                       paired with nothing, and Mario Golf's hills, strips scrolled sideways by their texcoords, had
                       their top rows aside of those below in the frames between as the Mini-Golf flyover pitched down
rt64 ea78fc1           RT64_INTERPOLATE_RECT_SCROLLS: an edge that came onto the scissor's from inside it, where the
                       game cuts the rect, is held there in the frames between, its texels moving with the other edge,
                       as at an edge that stayed: as the Mini-Golf flyover pitches down, Mario Golf's top strip of hills
                       leaves the picture over the top and the strip under it is cut there, and drawn between where its
                       top was and the scissor it left the picture's top row to the clear color's dark blue
rt64 12aa560           RT64_INTERPOLATE_RECT_SCROLLS: a rect that samples no texture (a combiner of colour alone, or
                       a fill) pairs too, among such rects alone, by the same combiner, other modes and colours, at the
                       same size, moved less than its longer side or 16 pixels, and one that moved is drawn between, at
                       the corners the game gave it to a quarter pixel: Mario Golf's ball far from the camera, a dot of
                       primitive colour two pixels by one, held its place for a game frame and then stepped a pixel
rt64 afdb738           RT64_FRAME_DUMP writes each frame of frames.bin as zstd ("RTFZ", 8 more header bytes: its size
                       and whether it is the bytes less the previous frame's), whole at least every 30, 4.7-5.5 times
                       smaller than raw; a browser's build writes them raw; no frames past 10 GB free
rt64 57778cd           RT64_SKIP_CAMERA_CUTS: a camera that held still the game frame before (its eye moved under a
                       twentieth of a near plane distance) and turned over 20 degrees or jumped over 4 cut too: Mario
                       Golf's end credits cut from golfer to golfer by turning a still camera 30-43 degrees, and the
                       frame between drew the next golfer partway from one camera to the other
rt64 04c76f2           RT64_INTERPOLATE_SCREEN_VERTICES: a group of screen writes pairs whole, and only when every pair
                       moved under half the view and within an eighth of it of the group's median motion: Mario Golf's
                       ball tracer, quads from a few vertices written again and again, paired other quads and drew one
                       stretched into a triangle across the course
rt64 dd17c96           RT64_INTERPOLATE_SCREEN_VERTICES: the group's median by an insertion sort, the file's includes as
                       before 04c76f2, whose <algorithm> met Beetle Adventure Racing's own includes (CI's beetle-patches)
rt64 84d36bd           RT64_INTERPOLATE_RECT_SCROLLS: a rect still unpaired pairs with the nearest, less than its
                       longer side away, that drew the same textures at another scale with the same texels at its
                       corners, within a texel, each edge drawn between where it was and where it is and its texture
                       stretched across it: Mario Golf's Play Modes wheel draws each mode's icon in two strips at a
                       scale of its own as it turns, and its strips slid in the game frames whose scale stayed and
                       stepped in the rest, off the pace of the wheel
rt64 1d1a0ee           RT64_INTERPOLATE_RECT_SCROLLS: a rect drawn from a tile copy pairs by what the copy holds (the
                       framebuffer, the part of it copied and where the tile samples it), not by the copy's ID, which
                       is reused for whichever copy of its size comes next: Mario Golf's intro fades one shot into the
                       next from a buffer it copies the old shot into in 38 strips, and on the fade's second frame
                       each strip paired by its ID with a copy strip of the first that many rows lower, the frame
                       between drawing the old shot's top half slid down, the new shot uncovered above it
rt64 3a0fdea           RT64_INTERPOLATE_RECT_SCROLLS: what a tile copy holds is looked up after the check that found
                       it (FramebufferManager::tileCopySource()), and kept at DrawCallTile's end, so the checks are
                       as before 1d1a0ee and the web support merges into game ports with checks or fields of their
                       own there (Rogue Squadron, SSSV and WWF No Mercy's checkTileCopyTMEM(), Pokemon Snap's
                       tileCopyRowOffset)
rt64 53ce431           RT64_INTERPOLATE_RECT_SCROLLS: tileCopySource() takes the tile's own TMEM address and finds
                       the region as the checks do (masked to TMEM's lower half, or the first with the ID for a range
                       that wrapped), so the call names no local of the web's check, which Rogue Squadron's and WWF
                       No Mercy's state.cpp don't have
rt64 82c7d86           RT64_SKIP_CAMERA_CUTS: a cut's step is kept for the next frame's check, where it was left
                       unknown and any jump over 8 near plane distances the frame after read as a cut again: Mario
                       Golf's flyovers of Yoshi's Island's holes 14 and 17, which fly fast from the doors that open on
                       them, stepped at the game's 30 a second for one to two seconds
rt64 1542af1           RT64_GAME_FRAME_WORKLOADS: a frame is interpolated into, and presented from, the framebuffer it
                       shows (the last one its workloads draw that the VI has shown), not an earlier color image of
                       its own that SkipBuffering's last three VIs hold: Mario Golf, as a putt's aim turns, draws the
                       course alone into the framebuffer it showed two frames before, then the whole picture into a
                       third, and 3-5 of 10 taps showed a frame of the course alone
rt64 a9a6970, 5674b91, RT64_SUBPIXEL_TEXRECTS, off on every build, Emscripten's too, for a game to turn on: a texrect
     15f91ad, 9e16563  that samples a texture in 1 or 2 cycle mode is drawn at its quarter-pixel corners, its texture
                       from its top, not on the whole pixels they round up to: Mario Golf's lens flare, which it places
                       by fractions of a pixel, stepped 4, 4, 3 and 3 pixels a game frame against the sun's light at
                       120 Hz. The last three only move it out of lines games' own RT64 changes touch: it adds lines
                       only, after drawCall.triangleCount += 2 and in the renderer's rect case, with no parameter or
                       DrawCall field of its own (PaxDino renames drawRect's last parameter, 1080 and Pokémon Snap
                       change the fields after rectAspect, Rogue Squadron the texcoord lines)
rt64 be196c9           RT64_STRETCH_SCREEN_COVERS: a triangle with no area holds none of the viewport's corners, where
                       its edge tests, all 0, held all four, and a call of one alone was a cover: Rogue Squadron places
                       its terrain pass by such a marker and takes its screen scale from it, so at 16:9 its terrain was
                       drawn about 1.33 times wider than what stands on it and slid under it as the camera turned
rt64 fbf407f           RT64_INTERPOLATE_RECT_SCROLLS: a textured rect that no other rect of either frame looks like
                       (the same textures at the same size and scale) pairs with its one look-alike in the frame
                       before up to four times its longer side away, past less than its side: Mario Golf's pin flag in
                       the sky, 8 by 16 pixels, moves 22 to 26 pixels a game frame as the view turns fast, and held
                       still between the game's frames and stepped once each against the course turning behind it
N64ModernRuntime       a file-backed Controller Pak (librecomp/src/pak.cpp) in the ports a game's
481338b                GameEntry sets in controller_pak_ports, bit 0 for controller 1, as saves/controllerpak_<port>.mpk
                       in the config folder: a 32 KiB pak in the .mpk layout emulators use, written whole on each
                       change. Every other port answers PFS_ERR_NOPACK as before, and a game sets no port by default;
                       a game that defines every osPfs function keeps its own pak. Excitebike 64 holds its Time Trial
                       ghosts there
N64ModernRuntime       controller_pak_ports beside save_type in GameEntry, away from the lines after on_init_callback
ecfbc79                that a game fork's own field patches in (CBFD-Recompiled-web's accept_rom)
N64ModernRuntime       controller_pak_ports after has_compressed_code and get_controller_pak_ports() after
cd4a7f4                get_project_version(), lines every game fork's runtime has as upstream's (RogueSquadron64Recomp-web's
                       has an older GameEntry and no get_config_path()), and the pak files in the folder of the game's
                       own save (ultramodern::get_save_file_path()), saves/ or the game's subfolder of it
N64ModernRuntime       recomp::get_controller_pak_ports() after run_thread_function, away from the lines Rogue
9c1766b                Squadron's runtime adds after game_status
rt64 5e192d2           RT64_HASH_DRAWN_FRAMEBUFFERS: without render to RAM, the framebuffers a list drew are hashed as
                       it ends, so the VI's check of RAM puts over the picture only what the CPU writes after a draw:
                       Excitebike 64 copies a track's models into its spare framebuffer as a race loads and the race's
                       first frame clears it black, and the copy, still in RDRAM, came back over the black for a frame
rt64 bf5c70d           RT64_HASH_FILLED_FRAMEBUFFERS, renamed from 5e192d2's option: only a framebuffer a fill-cycle
                       rect covered across its whole width and every row RDRAM holds of it is hashed as the list ends,
                       so what the CPU wrote where a list drew only part of a framebuffer still shows, as on the
                       console; checking RAM at the next list's start, as render to RAM does, still showed the copy
rt64 1ff931b           RT64_HASH_FILLED_FRAMEBUFFERS: FramebufferPair::filledRows and its reset moved away from
                       fillRectOnly, where BeetleRecomp-web's own patch adds a field, so that patch applies over it
rt64 19014a4           RT64_REJ_WITHOUT_NEAR_CLIP: a Rej microcode (F3DLX2.Rej, F3DEX2.Rej, F3DLX.Rej, F3DLP.Rej)
                       draws what lies past the near plane as a NoN one does: its reject box has no near plane, so
                       the console draws it, and RasterPS discarded it. Excitebike 64 draws its riders into their
                       shadow textures there, and no bike had a shadow. NoN is in a shader's key, so a Rej game's
                       list wants its triangles' entries again with it: 1080 Snowboarding's, WWF No Mercy's and
                       Mario Party 1-3's (Rej beside a clipping microcode) take them in their next update
rt64 a75df38           RT64_INTERPOLATE_RECT_SCROLLS: a rect of colour where the frame before drew one of its size,
                       in another colour, pairs with no look-alike elsewhere and is drawn where the game put it:
                       Excitebike 64's fades, columns whose alpha ramps across the screen, paired each column with the
                       one that had its alpha a game frame before, and the frames between slid them, a bright strip of
                       the picture where the ramp met the black
rt64 ea1d8e7           RT64_SKIP_CAMERA_CUTS: a projection RT64 left whole, a perspective turned by a view with no
                       translation, has its turn split from it for the check, and a camera whose eye then sits at the
                       world's origin has its step read from what most of the scene's transforms moved by, exactly
                       alike: Excitebike 64 puts its camera's place in each section's matrix on its outdoor tracks,
                       the check read every turn as 0, and at two cuts of its credits fly-through the frames between
                       drew the world halfway, a tree trunk filling the picture
N64ModernRuntime       GameEntry::controller_pak_banks, asked each time a game initializes a port's pak: its banks, 1
706c5f1                to 62, which a pak of another size has its files moved to if they fit, or 0 for a Rumble Pak
                       in the slot, which osPfsInitPak fails as libultra's does (status, queue and channel filled in,
                       then PFS_ERR_DEVICE). Null is one bank, as before. Rush 2049 picks its pak's size and its
                       accessory in its settings, and kept its own copy of pak.cpp for them
N64ModernRuntime       pak.cpp's header within 120 columns
179897d
rt64 153d053           RT64_PAIR_SAME_MESHES: a transform no call paired pairs with the frame before's that no call
                       paired either and drew the very same mesh, when the scene left only those two with it. Taken
                       out by rt64 7cec4af: Mario Golf's credits paired a sparkle that went with one that came
                       elsewhere, and trees across a cut to the shot's next view
rt64 782b673           renderToRAMLateDepthOnly: render to RAM's late copy brings only the framebuffers drawn as depth
RecompFrontend b2e6d31 buffers into RDRAM (set_render_to_ram_late_depth_only), for a game whose CPU reads its depth but
                       never its frames; a late batch that leaves nothing to copy waits for the GPU as it ends. Each
                       framebuffer copied is a readback of its own in a browser: Excitebike 64's page in Chrome at
                       3840x2000 drew 342 presents a second with it against 258
rt64 7cec4af           RT64_MOVE_UNPAIRED_WITH_CAMERA, in place of RT64_PAIR_SAME_MESHES: a transform no call paired
                       is drawn in the frames between as holding still in the world, moved back from its matrix by
                       the step most of its scene's paired transforms agree on, unless that step is more than 4 times
                       the frame before's. An object a game draws with another call as it nears, or that comes into
                       view, stood at its own place while its neighbours moved: Excitebike 64's track sections, fogged
                       under one render mode past a distance and plain nearer, left a line of the sky's colour across
                       the track and up the canyon walls on Mountain Quarry
rt64 1a688aa           RT64_INTERPOLATE_RECT_SCROLLS: a textured rect whose texture jumped, its texcoords moved a
                       quarter of what it spans or more, as it kept its top edge and changed size or moved along its
                       row half of it, where the frame before drew other rects with its look, pairs with nothing and
                       is drawn where the game put it, unless it is cut at the scissor's edge it holds; so does one
                       that moved along its row onto the place of a rect nothing paired with while another took the
                       place it left. Excitebike 64 draws each glyph of a font as a texrect of one texture page, so
                       its race timer's and score's digits paired with the frame before's, and the frames between cut,
                       stretched or slid them, the page's other glyphs showing through as vertical strips
rt64 59df529, 08533e4  RT64_SKIP_CAMERA_CUTS: a workload whose camera cut to another shot pairs none of its rects with
                       the frame before's either (RT64_INTERPOLATE_RECT_SCROLLS), and the frames between draw them where
                       the game put them: at Mario Golf's cut from the tee to the ball's flight, its far hills' texrect
                       strips paired with strips of the shot before 112 lines lower, and the frame between drew a row
                       of dashed hills or a band of vertical stripes across the fog at the top of the picture
rt64 73a58f0, 18066b5  RT64_DRAW_LINES, off unless a game turns it on: G_LINE3D (the line microcode's, which RT64 left
                       undrawn) drawn as a quad on the screen 1.5 pixels wide and half a pixel more a step of its
                       width, unlit, its corners moved apart on the GPU after the vertices are placed, so it follows its
                       ends in a wider picture and in the frames between. Mario Party 3's fishing line in Hand Line and
                       Sinker was missing, and lit from its white vertex bytes it was its ambient's dark grey-blue
rt64 11878b7, 18066b5  RT64_FILTER_BY_ALPHA, off unless a game turns it on: where a draw's alpha decides its coverage
                       or alpha compare, a texture's colour filtered weighted by its texels' alpha, so a sprite's edge
                       takes none of the colour of the texels it leaves out: Mario Party 3's crowds had a green line
                       round each sprite (Slot Synch), their palette's transparent green
rt64 e6c18c3           RT64_MOVE_UNPAIRED_WITH_CAMERA: where at most 3 of a scene's transforms are paired and they
                       agree on no step, the step is the one that brings more than half its transforms, at least 3,
                       each onto one of the frame before's matrices. Excitebike 64's Desert draws its ground under
                       blocks it numbers afresh each frame, each a matrix of its place less the camera's, so few were
                       paired, and the light lines across the dunes stayed in a quarter of the frames that had them
rt64 5cb5768, d729981, RT64_FRAME_DUMP's draws.bin: beside each game frame, each workload's pair and camera cut, each
     cbf4309, aee1652  call as it was paired (transforms, vertices, texture hash and tiles, a rect's move), the frames
                       drawn from it with their weights, and where each call landed in the target after its scissor and
                       the widescreen adjustments, and presents.tsv the game frame of each frame dumped, so a tool reads
                       from the dump alone what drew a part of a flagged frame and how it was paired; and docs/map.md,
                       the functions that pair, place and copy, and the logs and dumps that say what they did; d729981,
                       cbf4309 and aee1652 move its lines off those Rush 2049's, Conker's, Wave Race 64's, Beetle
                       Adventure Racing's, Banjo-Tooie's, 1080°'s, WWF's, Jet Force Gemini's, THPS2's, Space Station
                       Silicon Valley's and Rogue Squadron's own rt64 changes to the files (aee1652's frame line has no
                       loop frame)
N64ModernRuntime       RECOMP_ROM_ARCHIVES: Load ROM (select_rom) takes the ROM inside a .zip, .7z, .gz, .xz or .tar
6184b47, 5083f4a,      (a .tar inside a .gz or .xz too), known by its first bytes: every N64 ROM in it, in any byte
6f9303d                order, is given to select_rom as a temporary file, so the game's runtime checks and stores it
                       as a ROM picked by itself, until one is the game's; with none, it says the closest (another
                       version, another game, no ROM). .zip and .gz with miniz, .7z and .xz with the LZMA SDK's
                       decoders (thirdparty/lzma-sdk, public domain), sizes read before unpacking and nothing unpacked
                       past 256 MiB. Every archive was "not a valid ROM file" (tests/rom_archive_test.sh). select_rom
                       has only the call (rom_archive_select.cpp has the rest) and the CMake block sits after miniz's
                       add_subdirectory, so it merges onto the runtimes Mario Tennis, Pokémon Snap and WWF No Mercy
                       are on, which change those lines
rt64 c229457           RT64_INTERPOLATE_RECT_SCROLLS: a rect whose edges both moved by the same amount kept its size,
                       so it holds no edge at the scissor's: it is drawn between where it was and where it is, and the
                       scissor cuts it. Excitebike 64 slides its Rider Select bio's glyphs through the box's scissor as
                       the box opens and closes, and its stats' labels out through their panel's, and each glyph past
                       the scissor was held there and stretched from its other edge, the font page's texels showing
                       through it as vertical slivers in the frames between
rt64 93c7078           RT64_INTERPOLATE_RECT_SCROLLS: where the frames drew a different number of rects, the runs that
                       give a rect its own by order compare the glyph too (its texels at one corner or the other each
                       way), since every glyph of a font page has the same look and a run went on past one that came
                       or went. Excitebike 64 culls each row of its Rider Select bio as it scrolls out of the box, and
                       the glyphs after it took the glyph a place along for their own, failed to pair and stepped at
                       the game's rate while the rest of their lines glided
rt64 b3fdb32           RT64_INTERPOLATE_RECT_SCROLLS: a rect pairs with its one look-alike up to four of its sides away
                       (fbf407f) only where no other rect of either frame draws its textures at any scale or size, not
                       only at its own. Mario Golf's sparkles over the pictures of its credits, a few textures at a
                       dozen sizes, were each the only one of their size, so a sparkle paired with another 20 to 71
                       pixels away and the frames between slid it across the picture
rt64 be37c65           RT64_INTERPOLATE_RECT_SCROLLS: a rect that moved, with a look the frame before drew more than
                       once (a glyph), is left unpaired where its line (rects of one scale and alike size along a row)
                       has at least three times as many rects unpaired as rects that moved with it. Excitebike 64's
                       quit prompt replaces its pause menu in place, and a few of its glyphs paired with the same
                       letters of the menu's words less than a glyph away, so the one frame between drew them out of
                       their lines
rt64 1713fee           RT64_INTERPOLATE_RECT_SCROLLS: a slide goes to a tile entry several rects share (RT64 gives a
                       call new ones only when the texture's state changed) only where every paired rect drawn from it
                       asks for the same, an unpaired one having no say. Mario Golf's lens flare draws its eight
                       circles from one texture, and the slide of the one cut at the screen's corner moved the other
                       seven's textures too, so between the game's frames each showed a cap over it
rt64 6915fcd           RT64_FRAME_DUMP's presents.tsv names the framebuffer each frame shows (its color image's
                       address, a fifth field): the one the present took for the game's own frame, the interpolation
                       target for one between. A frame can draw several and show any one, and a tool took the largest:
                       Mario Golf's credits fill one the window's size and draw the picture into another, 226 rows high
rt64 bbc5ba1           RT64_RDP_DECAL_TOLERANCE: a decal (ZMODE_DEC) passes within the RDP's depth tolerance of the
                       surface under it, 2 to 4 times the slope a native pixel (1 to 2 past depth 0x38000, ParaLLEl-RDP's
                       depth_test.h), not 1 time: Mario Party's Coin Block Blitz puts its ? blocks' shadows 1.1 to 4
                       times the slope above the grass, and RT64 drew none. Off unless a game turns it on. The pin is
                       rt64 401c02e, which carries f754c0d, db68b9d, 28e2fca and 401c02e too, after it on the fork's main,
                       which have rows of their own
rt64 f754c0d           RT64_RECT_OWN_PIXEL_GRID: without Upscale 2D, a texrect steps its texture a native pixel at a
                       time from its own left and top edges, its native pixels as wide as its own scale draws them,
                       not on the screen's grid of square ones. A rect stretched across a picture RT64 draws wider than
                       4:3 started partway along a native pixel of that grid, and its first high-res columns took the
                       texel before its first: Excitebike 64's Original Excitebike, 8x8 tiles wrapped at 16 texels,
                       drew a green or black line of each tile's unfilled 16th texel down every tile's left edge
rt64 401c02e           RT64_RECT_OWN_PIXEL_GRID: a texrect's grid, its native pixel width and where its edges fall in
                       it packed in one value, goes in the draw's RenderIndices entry, not RasterParams' padding, and
                       RasterPS reads it in a block of its own. Recomps that rewrite the draw loop (Rush 2049) or the
                       lines beside it in RasterPS (SSSV, WWF No Mercy, Rogue Squadron) didn't take f754c0d's patch.
                       Under it on the fork's main are rt64 db68b9d and 28e2fca, which have rows of their own
rt64 f1eafa3           RT64_INTERPOLATE_RECT_SCROLLS: a rect drawn from a tile hashed as raw TMEM (all 4096 bytes, as
                       for a tile masked to 128 by 128) pairs by the hash of what its texcoords sample (sampledHash),
                       not of all of TMEM. Excitebike 64's place arrow is one, a CI4 tile whose palette is followed in
                       RAM by the next rider's data: its hash changed with that and with what earlier draws left, so
                       it went unpaired and held still for a game frame's presents, then jumped. Over 16 s of a race
                       at 120 Hz, the small moves it made unpaired wholly on the picture went from 17 to none
rt64 11ffecc           f1eafa3's sampledHash is defined at the top of fullSyncFramebufferPairTiles and worked out for
                       every raw TMEM tile, with no argument to uploadTile: the lines at uploadTile's arguments and its
                       call are what Jet Force Gemini's, Rogue Squadron's and Rush 2's own RT64 change, and their web
                       patches stopped applying over f1eafa3. Only a rect's is compared, as before
rt64 db68b9d           RT64_INTERPOLATE_RECT_SCROLLS: a nearer look-alike of another size passes for the rect cut
                       (rt64 e102336) only where it shows the same texels at a corner on each axis. A font page's
                       glyphs share a look: Excitebike 64 slides its Rider Select stats card 7 pixels a game frame, the
                       width of its font's r, and the b beside Turbo's r lay nearer, so the r went unpaired and the
                       frames between drew it on the next letter, the labels dropping letters as the card slid
rt64 28e2fca           RT64_INTERPOLATE_RECT_SCROLLS: where three or more paired rects drawn one after another drew the
                       same picture and more than half moved alike, one that moved more than 3/8 of its side from the
                       run's middle move is left unpaired: a particle come in the slot of one gone, not one moved.
                       Excitebike 64's campfire smoke, a column of a dozen and more puffs, slid a puff or two 8 to 19
                       pixels up or down the column in the frames between, so the column stepped once a game frame
rt64 690a188           RT64_INTERPOLATE_RECT_SCROLLS: a row of texture rects at one y pairs whole, at the one step that
                       leaves the fewest of the tiles the two frames' rows share on a tile of another look, before the
                       passes by order and by nearest. Excitebike 64's NES Excitebike draws its playfield as a row of
                       8x8 tiles, each with a texture of its own, and those passes paired a tile with a neighbour of
                       the same look a tile over: a band of the track stepped back and forth by a tile in the frames
                       between and its lane dividers shimmered (tiles off their row's step in 699 of 2249 frames
                       before, 51 after).
rt64 4843534           RT64_FIX_LR_SPANNING_RECTS: Fix LR with Scissor moves a rect's bottom edge onto the scissor's
                       only for a rect that spans the scissor's width, and its right edge only for one that spans its
                       height, as a rect a pixel short of filling the screen does. Excitebike 64's Hill Climb scissor
                       ends a row below its time from the countdown to half a second after GO, and each glyph ending a
                       pixel above it (the 0s, the e of Time:) was stretched over a row its font page never writes:
                       dashes under them. Its NES Excitebike's playfield, a row of 8x8 tiles scrolling under the
                       scissor's right edge, had its last tile drawn 9 pixels wide and then 7 as that tile's edge
                       passed within a pixel of the scissor's, its edges paired a pixel apart, so the frames between
                       drew it stretched and the picture's right edge shimmered (about 11000 tiles in 766 of 2258
                       frames of a frame dump; none with this).
rt64 e504e65           RT64_UPSCALED_RECT_LAST_TEXEL: a texrect drawn upscaled (Upscale 2D, a scaled one under its
                       default Scaled Only) is kept to the texels the RDP samples, from its first pixel's to its last's.
                       Drawn at a high resolution, its last native pixel stepped on toward the texcoords at its far
                       edge, a pixel's step past the last texel the console samples, and a rect shrunk by stepping over
                       more texels a pixel reached the next picture on its texture page: Excitebike 64's place in the
                       top right, its glyphs grown and shrunk as the place changes, drew a white line down its right
                       and along its bottom for those frames, on the desktop too. In five plays none did with this.
rt64 a9ac524           RT64_RECT_OWN_PIXEL_GRID: a rect's native pixels step from its own first texcoords by its
                       dsdx and dtdy, as the RDP steps them, not on a grid of the screen's pixels: a pixel takes the
                       texcoords of the native pixel whose span of them its center is in. A rect is placed on whole
                       pixels of the screen, so it is drawn a little wider or narrower than its scale makes it (a
                       42-pixel tile at 12.8 a native pixel drawn 538 wide), and the scale itself is a hair off any
                       256th (3.000733 for 3 at 1400x720): a grid of screen pixels drifted from the rect's texture,
                       and a native pixel whose line fell a hair early took the texel before. Excitebike 64's time
                       HUD, placed from a side of a picture wider than 4:3, showed each glyph a texel late, the one
                       before as a line down its left, at 1400x720 and none at 960x720; with this none at either.
                       Original Excitebike's NES picture at 4096x2160 doubled four columns of its title's letters on
                       one row and drew five a column late, against 960x720 and 1280x960, where a native pixel is a
                       whole number of the screen's; with this each column is where theirs is.
rt64 bfdb651           RT64_SLERP_CAMERA_ROTATION, off on every build, Emscripten's too, for a game to turn on: a
                       view no matrix group decomposes is turned between two game frames by a slerp of its rotations
                       and its eye lerped, not lerped a component at a time, which shrinks what the rotations have
                       apart by the cosine of half their angle in the frames between: Turok 2 looking up and turning
                       drew those 0.18 px (of 640) sideways off the line between the game's own, snapping back each
                       game frame, and 0.00 with it; 0.25 px vertically at eye level, 0.04 with it
rt64 b486953           the same turn with its own copy of the eye's math, called after the interpolateProjection line,
                       so it leaves RT64_INTERPOLATE_CAMERA_EYE's #if and the two lerps' lines as they were: Rogue
                       Squadron's and Conker's own rt64 changes meet those, and the patch didn't merge into them
rt64 72566fb           RT64_SKIP_CAMERA_CUTS: a step the frame before that isn't known is taken as 8 near plane
                       distances, not 0, so a jump cuts only past 32 and never from rest, and the world's step is
                       always judged against one: in a race what most transforms moved by alike is the rider's, and
                       Excitebike 64's bike lurching 8.4-9.3 against the camera in a hard turn was cut from rest, the
                       picture held for a game frame and then jumped; with this its race has none and its credits
                       keep all seven cuts
rt64 1d833b1           RT64_UPSCALED_RECT_LAST_TEXEL: the last texel's lambda names its parameter edge, not far,
                       which Windows' minwindef.h defines as nothing: on Windows `far - first` read `- first`, and
                       each upscaled rect was kept to texels outside its own (24..43.06 boxed as 1.004..24), so a
                       Windows build of Excitebike 64 drew its outdoor skies as flat bands, one colour each 8-row
                       strip, and lost its minimap's outline, its place readout and its dust. A page never did
rt64 a015de0           RT64_DRAW_PAST_SIDES: a triangle wholly beside the scissor, within its width to its left or
                       right, counts in its pass's drawColorRect as the column at the scissor's edge, so a pass made
                       only of triangles past 4:3's sides, which a wide picture shows, is still drawn: Mario Party
                       2's parade runners, drawn in an RSP task of their own, vanished one by one short of a wide
                       window's edge and left their shadows running on (13 of 109 shots of Pirate Land's parade had
                       a lone shadow; with this none, and the runners reach the window's edges)
rt64 ed92d38           RT64_COPLANAR_OVERLAYS: a call whose triangle shares a corner with one an earlier opaque
                       depth-writing call drew, and lies over it, is drawn nearer by a render pixel of its depth
                       slope (its viewport's far end pulled in, a 1024th of the range at most), so a second layer
                       laid over a surface from the same corners, triangulated another way, covers the first.
                       Excitebike 64's brick and concrete track walls crawled with a hatch at high resolutions, the
                       first layer let through by how each triangle rounds the depth they share
rt64 1bb9cc0           RT64_COPLANAR_OVERLAYS: its includes beside the file's own header's, off the lines Wave Race
                       64's web port adds its own includes to with a plain git apply
rt64 7b31af4           RT64_INTERPOLATE_RECT_SCROLLS: a textured rect left unpaired that meets rects of its scale
                       along the whole of an edge, each having moved that edge by the same amount (a paired one that
                       stayed by none), moves with them, and passes the move on to an unpaired rect it meets; its edge
                       on the scissor's stays. Mario Party's Crazy Cutters shakes its quadrants a pixel or two each
                       game frame as it reveals the cut, each drawn as ten strips 12 rows high, and the strips the
                       crack had just been drawn into paired with nothing: at 120 Hz a dark line half a row high
                       crossed a quadrant at their joins in 2 of each reveal's ~150 captures, none of 454 with this
rt64 3c9ac88           RT64_DRAW_PAST_SIDES: its block above the viewport clip rect's lines, past a blank line of
                       upstream's, so the patch merges onto an rt64 without them (Banjo-Kazooie's 6f1c2d9, Rogue
                       Squadron's): between them, it met that change and left conflict markers. The same rect, so
                       it draws the same. Also the space a015de0 dropped after RT64_KEEP_THIN_RECTS's name
rt64 347020c           RT64_COPLANAR_OVERLAYS: its code in its own header (rt64_coplanar_overlays.h), two short
                       hooks in the renderer, off the lines Pokemon Snap's, Beetle Adventure Racing's, Tony Hawk's
                       Pro Skater 2's, Jet Force Gemini's and Conker's ports' own patches to
                       rt64_framebuffer_renderer.cpp change (its message names Snap's as Snowboard Kids')
rt64 9b3355b           RT64_COPLANAR_OVERLAYS: an overlay's shortened depth range set in drawCallTriangles, which
                       sets back the loop's range after it, so the draw loop's viewport block is upstream's again:
                       Rush 2's port moves that loop body out an indent level, and its patch met 347020c's lines there
rt64 fccca93           RT64_INTERPOLATE_RECT_SCROLLS: a textured rect farther than its longer side from its own (by
                       the two frames' order), less than four of its sides each way, pairs with it where it drew the
                       same picture and the rect of its size and scale nearest it, paired by order with its own picture
                       too, moved alike (within 3/8 of its side, or a quarter of the move, as a turn in perspective
                       moves what is nearer the edge farther); the pass leaving a run's strays unpaired counts one
                       that moved farther than its side alike with the nearest alike rect as alike too, a slower one
                       judged by the middle move alone as before. Mario Party 2's tree room draws a tree's apples as
                       sprites 24 by 26 in no order of where they hang, some the only one of their picture, moving 26
                       to 64 pixels a game frame as the view turns: each was held in the frames between and stepped
                       once a game frame (0 then 81 to 90 pixels a present at 60, the leaves 33 to 49 each); now 36
                       to 41 against the leaves' 41 to 45, from the turn's first game frame to the last but two
rt64 547f3ed           RT64_INTERPOLATE_RECT_SCROLLS: three or more unpaired textured rects of the same textures,
                       size and scale pair by the move most of them share (less than their side, the most of them
                       taken onto a look-alike of the frame before within an eighth of it or a pixel), each with its
                       own where the move takes it there, else the nearest. Excitebike 64 draws a campfire's smoke as
                       a column of 14 to 18 puffs, a new one in the slot of one gone, and its own or the nearest
                       look-alike was a puff beside it for up to 8 a game frame, held as the rest glided: 430 of 1921
                       puffs where the column moved 2 pixels or more, now 17 of 733. Sprites moved farther than their
                       side have no such move and pair as before
rt64 6e3123b           RT64_SKIP_CAMERA_CUTS: a workload cuts to another shot, its rects paired with none of the frame
                       before, where the scenes whose camera cut draw more than half of the calls of those judged, not
                       where any one does. Excitebike 64 draws each rider under a projection of its own, and a few
                       times a race one or two riders' cameras jump 30-72 near plane distances where the rest go on at
                       1-10: the Desert's campfire smoke was drawn without the frames between there and jumped a game
                       frame's move in one present. Those scenes draw 3-10% of the calls judged; its cuts before the
                       race all of them, and they still cut
rt64 7dbd5d4           RT64_COPLANAR_OVERLAYS: a call's own triangles laid over each other on one plane are drawn in
                       layers. A triangle that shares a corner with an earlier one of its call, lies over it and is on
                       its plane (within two render pixels of its slope) is a layer over it, and the call is drawn in
                       runs of one layer's triangles, each layer the call's slope nearer, a 1024th at most in all.
                       Excitebike 64 draws a brick wall's quad with both diagonals in one call: what ed92d38 left on the
                       walls was these, not the frames between game frames. On Houston's first turn at 3840x2160, frames
                       with over 300 hatch dots went from 8 of 1193 to none of 1136, the most from 936 to 142
rt64 70432dd           RT64_COPLANAR_OVERLAYS: the layered calls' runs cleared where a frame's first framebuffer pair
                       starts, and declared after the descriptor texture members, off the lines Jet Force Gemini's, Wave
                       Race 64's and Rush 2's own rt64 patches change (resetFramebuffers and the members above)
rt64 0f25555           RT64_COPLANAR_OVERLAYS: kept per workload, the overlays worked out at a workload's first present
                       and given again at the presents after it while each call, its scales and drawsNothing match (a
                       workload still being recorded is always worked out), and the corners in flat multimaps. Worked
                       out at every present with hash maps, they were 37.5% of a page's render thread in Chrome: in
                       Excitebike 64's races, uncapped on a 360 Hz display, 54-64 presents a second (233-246 before
                       the overlays), 252 with this. Its desktop build, which turns them on, fell from 60 to 55 at 60 Hz
rt64 9ea5d17           RT64_PAIR_SCENES_BY_ID: a scene of the game frame before pairs with one of this frame only where
                       their first projections' matrix groups have the same ID, a group with no ID of its own (auto or
                       ignored) only with another such; a game that gives its projections no IDs pairs as before.
                       Excitebike 64 loads each rider's camera times its bike's matrix as a projection of its own, a
                       scene each, and paired a rider with another's scene or the world's: in 120 Hz dumps of Goldmine
                       Rush the riders in the distance were drawn between game frames at another's place, merged with
                       one, or not at all, and the place marker over the rider ahead slid off it by more than 5 pixels
                       in 14% of them (1% with this and each rider's projection in a group of its own)
RecompFrontend 08b3685 Texture LOD, a Graphics option: Sharp (its default, as before) picks each texture's mip-map level by
                       the output resolution (RT64's textureLOD.scale), Original as the console does at 240p. At 1080p
                       Sharp brings each level in about 4.5 times as far out, and Turok's far ground stayed sharp
                       through its fog, which read as thin; with Original it came within a level of Angrylion's colour
RecompFrontend b98912c Texture LOD's <atomic> included after <algorithm>, below the lines Rush 2 Recompiled's own changes
                       add at the file's top, where the web patch's merge stopped
RecompFrontend ed4a156 Texture LOD's <atomic> included after the file's project headers: after <algorithm> it was in
                       the context of Rush 2049's and Super Mario 64's builtin texture packs, which then didn't apply
RecompFrontend e03cd7c Texture LOD's option id beside api_option: after ds_option, the last of upstream's, it met the
                       ids WWF No Mercy's own fork adds there, and the web patch stopped applying to it
rt64 bf04670           RT64_INTERPOLATE_RECT_SCROLLS: 7b31af4's pass counts a rect it meets only where that one's
                       texcoords go on from its own across the edge they share (the same span along it, the next
                       row or column within a quarter texel), so only a strip of the same picture has a say. Crazy
                       Cutters' two lower quadrants draw their bottom strips at the same rows; when both shook alike
                       the left one, its bottom edge held on the scissor's, vetoed the right one's move, which stayed
                       while the strip above it slid: the dark line under the crack again, in 1 of 909 captures at
                       120 Hz, none of 521 with this
plume 0fa4d48          WebGPU: a multisampled depth target is made with COPY_SRC and COPY_DST too, so it can be copied
                       whole (RT64's gEXPushDepth, rt64 b8d463b)
rt64 b8d463b           gEXPushDepth and gEXPopDepth, extended GBI: what is drawn between them tests and writes depth
                       among itself, and the depth buffer after is what it was before (a copy of the whole target, at
                       its own sample count, aside and back). gEXSetDecalFront: a decal behind the surface under it
                       passes only within the depth's precision, not its slope too. Mario Party 2 draws a faded model
                       as a depth pass and then its colour where that depth is the nearest, one blend a pixel, and
                       Crane Game's light wash over the pipe off the inside of its far wall: the white lines over both
rt64 967b8e6           b8d463b's lines moved off those the games' forks change, so their CI merges it: the three commands
                       numbered from G_EX_WEB_FIRST (0x100) and dispatched apart from Map, their state in
                       RDP::extended.web, the decal front and the draw's depth group in RDPParams' float3 padding (not
                       convertKPad, after which Pokemon Snap adds its own), RasterPS reading the decal front where it
                       uses it, and the depth copies added as a scene is submitted rather than in the call loop
rt64 f959b2e           RT64_SKIP_CAMERA_CUTS: with RT64_PAIR_SCENES_BY_ID, a camera in a matrix group with an ID of its
                       own is judged for a cut too: there it pairs only with its own camera of the game frame before,
                       never another object's, which is what kept such cameras out. Excitebike 64 draws each rider
                       under a projection in a group of its own, and judges its cuts through them: unjudged, a 120 Hz
                       dump of its first track had no cut verdicts, a shot change in the race drawn partway from one
                       shot to the other in the frames between (frame_check's PARTWAY) and 4 frames unlike both
                       neighbours; with this, 3 verdicts, each a real shot change, none partway, 1 frame unlike both
rt64 97c5521           RT64_INTERPOLATE_RECT_SCROLLS: a texrect at the scissor's edge (or the color image's left, under
                       a scissor reaching past it) takes tile entries of its own, and so does the call after it: one the
                       game cuts there as its picture moves on asks for a slide of its own, and sharing an entry
                       (1713fee) it got none. Mario Party 3's Vine With Me cuts the leftmost piece of its canopy at the
                       screen's left, and in 60 Hz dumps it was drawn out of step with the rest in 248 of 290 frames
                       between the game's own while the canopy moved; with this, 12, and pace finds no place off
N64Recomp 83da3ab,     a patch replacing a function the config hooks fails the recomp's link, naming the function: the
6bef5e2, 4e6ae5d       game's run and the patches' each define recomp_hooked_function_replaced_by_a_patch_<name>
                       beside such a function, so a hook a patch would skip is a duplicate symbol. Its name follows the
                       function's own after the preprocessor, so payloads renamed by macros and linked together (the
                       THPS hosts' code classes) get one each. Not the mod tools. Every build (tests/patch_hook_check.sh)
N64Recomp f167c67/     the patches' run fails by itself, naming the function, where its config's hook_configs names the
418114f                game's configs and a patch replaces a function one of them hooks: it needs no ROM, so CI's
                       patches build (PatchesLib) fails the PR, where the link above fails only a build from the ROM.
                       Without the key, as before (tests/patch_hook_check.sh). Checked in a function of its own,
                       called right after main() sets the trace mode, where no port's own N64Recomp patch reaches
N64Recomp 72afe79      a reloc made NONE once its reference symbol is written into the instruction points at no section
                       (SectionAbsolute): it kept the reference section's index, which the recompiler looked up among
                       the ELF's own sections, a read past their end that crashed a patches' run now and then on
                       Windows. Upstream's bug too; the output is unchanged
rt64 a14f6f1           RT64_INTERPOLATE_RECT_SCROLLS: a rect cut at a held edge (the scissor's) pairs when its free edge
                       moved less than its longer side over both axes and frames, and less than half the scissor that
                       way, not less than its side the way it was cut: Mario Party 3's Parasol Plummet scrolls its
                       wall's strips up 5 rows a game frame, and the strip crossing the top of the picture went
                       unpaired, a row of black across the top for a frame in 6 of 7170 frames at 1920x1080
rt64 6ee9b9e           RT64_GAME_FRAME_WORKLOADS: two frames' lists of workloads shifted by one, with as many or not,
                       pair by camera: a second pairing leaves out one workload more of each list where the pairs'
                       cameras differ the least, and is taken when they differ on average less than a quarter as much as
                       87037a9's pairing's and it doesn't only leave out pairs of that one. Mario Party 3's four-player
                       races begin a frame a workload later or earlier several times a minute, and every quarter paired
                       with another's, not interpolated with its scenes paired by ID; in 80 s of Frigid Bridges it was
                       taken 10 times in the race, each pairing every quarter with a camera exactly its own, and no
                       frame drew unlike both neighbours
rt64 a5f65cb           RT64_INTERPOLATE_RECT_SCROLLS: where two frames drew different numbers of rects, a run of rects
                       paired in order stops at a pair that moved farther than the rect's shorter side while a look-alike
                       of either is a quarter as far or less from the other (and nearer than its longer side): the order
                       went on past a rect come or gone of the picture beside it. Mario Party 3's Vine With Me draws its
                       canopy and trunks as rows of strips 124 and 150 pixels wide, and a strip come in past the
                       scissor's right edge made the run from the end pair each strip with the one 139.5 or 148 pixels
                       along, slid across the picture between frames; in a 158 s dump at 120 Hz the frames drawn unlike
                       both neighbours went from 1 (the canopy) to 0
rt64 6af6832           RT64_COPLANAR_OVERLAYS: the kept pairs (0f25555) share one set of triangles and corners, emptied
                       as each pair begins, so a kept pair holds only its calls and runs. Each of up to 32 held its own,
                       about 4 MB where Rush 2 draws a whole track, and its page ran out of heap 70-76 s into a race
rt64 d2035cf           RT64_COPLANAR_OVERLAYS: a triangle wholly off the screen (behind the camera, or past a side of its
                       call's scissor by a quarter of it) is left out, every on-screen layer still found in the same
                       order, and a triangle's neighbours are tested once each, with an edge-side and a box reject.
                       Working out a whole track cost Rush 2's page two fifths of its presents in a race: 259 against
                       Pages' 242 now, where the exact work drew 145 against 239
rt64 06543e1           Texture filter: textureFilter.forcePoint (off by default, a checkbox in the debug UI's
                       enhancements) samples every texture at its nearest texel, models included; off, the shader
                       descriptions are the game's own and prebuilt shader lists still match
rt64 aa0fa34           RT64_COPLANAR_OVERLAYS: the corners in one open-addressed table read once per corner of a call,
                       each vertex's off-screen tests and each triangle's box worked out once, and an off-screen
                       triangle kept only as its layer. Every call gets the same depths and runs, bit for bit; draw()
                       takes 15% less time over five replayed frames of Rush 2's race (wasm)
RecompFrontend eb16d43 set_texture_filter, Original (each draw's own filter, the default) or Nearest (rt64 06543e1's
                       textureFilter.forcePoint), taken before the next display list as Texture LOD is. Not on the
                       Graphics tab: a game that offers it adds its own option and calls this
rt64 feafb9d           RT64_INTERPOLATE_RECT_SCROLLS: a pass's target is at least as tall as the bottom each moved rect
                       stood at the game frame before (rectMoves), inside its scissor, as viewportRect does for
                       triangles. Mario Party 2 draws a minigame's title, rising in its bubble, in a pass of one rect
                       a letter; the frames between cut its last rows off where the letters' bottom stood that frame
RecompFrontend 4a5780b Texture Filtering, a Graphics option after Texture LOD: Original (the default, as before) or
                       Nearest, set as eb16d43's set_texture_filter, saved as texture_filter. The setter leaves
                       renderer.h, so a game's own copy of the option stops compiling instead of drawing a second row
rt64 af30e27           Presentation: newestFrameFirst (off by default; desktop builds only). A game frame whose workload
                       is done is presented at the display's next refresh in place of the frames interpolated from
                       the one before that still wait, and a newer frame still being drawn is waited for up to 4 ms.
                       Without it a new frame waited a refresh more behind them (a Mario Party's Input Lag option)
N64ModernRuntime       set_present_at_swap (off by default; with ULTRAMODERN_SCREEN_UPDATE_AFTER_VI): a framebuffer
46bb481                the game swaps in has its screen update queued at the swap, and the VI after queues none for
                       the same registers, so it is presented a VI (16.7 ms) sooner
RecompFrontend fcf9e95 set_newest_frame_first, rt64 af30e27's presentation.newestFrameFirst, taken before the next
                       display list as Texture LOD is. Not on the Graphics tab: a game that offers it calls this
rt64 5b82333           newestFrameFirst's check in the present loop's else branch, after the wait for the interpolated
                       frame, and its default the field's initializer, not a line in the constructor: off the lines
                       Wave Race 64's, Jet Force Gemini's, Pokemon Snap's and WWF No Mercy's ports change, where
                       af30e27's change stopped their patches applying
N64ModernRuntime       The VI thread's update and screen update are its lines again, as Rush 2's, Beetle Adventure
78ee2c7                Racing's and WWF No Mercy's ports change them: the action queue drops the VI's screen update
                       for the registers a swap queued (enqueue_at_swap), and update_vi() takes a lock of its own,
                       as a swap calls it on the game's thread too
N64ModernRuntime       The swap's screen update sets its registers by name: WWF No Mercy's port puts a field of its
a12b3b9                own before them in ScreenUpdateAction, where 78ee2c7's brace initializer stopped it building
rt64 b49efa0           RT64_INTERPOLATE_RECT_SCROLLS with RT64_SUBPIXEL_TEXRECTS: a rect is paired by the texcoords
                       at its corners on the whole pixels it rounds out to, which the texel tolerance was judged by,
                       not its own from its top: Mario Party 3's brick wall, re-cut into strips every game frame as
                       Bobbing Bow-loons' intro zooms out, missed a strip by hundredths of a texel, and the frames
                       between drew it where the game put it while the strips beside it slid
rt64 be63379           Game frames: the rest of a frame that ended once drawn (GameFrameEnd::Drawn), coming with no
                       present between them, is drawn with the frame as one, in its place, against the frame before:
                       Mario Party 3's Frigid Bridges, 7-9 drawing workloads a race frame, was cut where the count
                       rose, and its rest drawn as a frame of its own showed the fourth quarter black under its
                       water, or the water opaque, for a frame
RecompFrontend ad586bb The launcher's refusal of a picked file (not the game's ROM, the wrong version) is shown from a
                       thread of its own, owned by the game's window, and the file dialog's callback returns: shown on
                       the UI thread with no parent (message_box), the box opened behind the window on Windows, and the
                       window stopped drawing while the UI thread waited on it, holding ui_state_mutex. In
                       ui_launcher.cpp, clear of the lines game forks patch: Rush 2's own patch rewrites message_box, and
                       PaxDino's, SSSV's and Beetle's add lines where a change to it would go. The web and macOS keep
                       message_box
rt64 7d2a331           RT64_INTERPOLATE_RECT_SCROLLS: a rect drawn at another scale than the frame before's pairs if
                       the texels at its corners are within what a pixel of each spans at its scale, not a texel:
                       Mario Party 3's Story Mode setup zooms each cloud puff a little every game frame, drawn at
                       about half its texture's size, and a puff a pixel narrower as its edges rounded ended 2 texels
                       off, went unpaired, and the frames between drew it where the game put it while Lakitu slid
N64ModernRuntime       d98135e's settings on every build, not only a page's: a desktop build saved every option at its
92ac891,               first start and at every save, so a default a newer build changed (a Mario Party's Texture
e68dd3a                Filtering, Nearest over the frontend's Original) never reached a player who had run an older
                       one. load_config gives an option the file leaves out its default, clear of the lines of
                       parse_config_option_json_value that Rush 2's port changes. A desktop file saved before it still
                       holds every option until its next save. Bindings are still saved in full on a desktop build:
                       Rush 2049's port patches the lines 3993399's guard is on
N64ModernRuntime       delay_vis(by) (ULTRAMODERN_DELAY_VIS): every VI from the next one on, and the count with them,
2e60d55, d8ef143,      moves by that much, so a game moves its own frame clock; 0 unless called, every VI on its time.
bb3a671, 771eab2       The Mario Party engine's netplay slows a copy ahead of the others by its pace: two Mario Party 3
                       copies in a match, one with its clock 1% fast, 3 minutes: without it the fast copy waited for
                       the other 17 ms of each 33 ms frame (p95 32), with it 1.5 ms as the other; neither missed a
                       frame. The part short of a VI is in get_start()'s body and the whole VIs move total_vis in one
                       line at the end of the VI loop, which counts that VI again on the moved clock (counted from the
                       start, a VI that woke a little late was one too many and the next came a VI late: 21 frames
                       missed in 3 minutes): off the lines that time and count VIs, which Rush 2's, Rush 2049's, SSSV's
                       and DKR's ports rewrite (SSSV's time_since_start() too), and the declarations after the header's
                       namespace, not after sleep_until; and 60 VIs a second in it, not get_speed_multiplier(), which
                       Rogue Squadron's runtime has none of
rt64 04b4dd1           RT64_INTERPOLATE_RECT_SCROLLS: look-alikes that moved farther than their side pair by the far
                       move they share, a rect left by the move of the paired look-alike nearest it on the screen, and
                       a rect's own (drawn in the same order) is reserved for it: Mario Party 2's tree room turns
                       between trees with its apples, sprites of one texture, moving 26-64 pixels a game frame, faster
                       nearer the screen's edge, and RT64 paired them with their neighbours or left them unpaired, so
                       the frames between shook them on their leaves or held them, then jumped (apples mispaired 29 to
                       1, unpaired 64 to 19 over the room's six turns)
rt64 61a544e           RT64_DROP_CPU_WRITTEN_FRAMEBUFFERS: without render to RAM, a framebuffer is dropped once the CPU
                       has changed a quarter of its bytes since a list last drew into it (what RDRAM held of it at the
                       list's end against what it holds at the next list's start), as uploadRAM() does with render to
                       RAM: nothing checked, so RT64 kept every framebuffer a game ever drew and drew a texture loaded
                       from that RAM from its old picture. Mario Party draws a 320x240 framebuffer in its heap as it
                       starts, and after about 40 minutes of a board the rules screen's minigame preview, decoded
                       there, was drawn black or only its top rows
rt64 ac925ce           RT64_DROP_CPU_WRITTEN_FRAMEBUFFERS: a framebuffer's RAM is kept as its pair's tiles load
                       (fullSyncFramebufferPairTiles()), outside the lines Rush 2049's split-screen sync moves
rt64 fc37405           RT64_DROP_CPU_WRITTEN_FRAMEBUFFERS: std::equal and std::copy, no <cstring> include among
                       the ones Jet Force Gemini's rt64 patch adds to
rt64 340c756           RT64_INTERPOLATE_RECT_SCROLLS: where both frames drew as many rects, a run of look-alikes
                       stops only at a look-alike one place along in the draw order: nothing stopped a run then,
                       so Mario Party 3's Vine With Me, whose canopy turns over in rows of 216 rects in both
                       frames, paired each 150-pixel strip with its neighbour 148 pixels away, and the frames between
                       slid the canopy sideways up to 139 pixels for three frames, then snapped it back (strips paired
                       that far 126 to 0, canopy jumps 14 to 0 over one play of it)
rt64 4608dac           SkipBuffering: a present that finds its display frames all shown (shownAgain) waits, for at most
                       a game frame, for the first display frame of the frame the workload thread is drawing
                       (drawingWorkloadId, kept from past its wait for the present before it): aabee0e shows a frame
                       once its first display frame is drawn, often a present early, so the present for the VI's own
                       frame showed nothing and the interpolated screen held a game frame. Excitebike 64 on Direct3D
                       12, a 4K target at 120 Hz, a race at Canyon Chasm: 34-38 holds of 40-58 ms and 64-95 game
                       frames never shown, against 0-1 and 1-2 after, the game's own frames as many
rt64 f6065a2           SkipBuffering's present wait: after the presentThreadRunning check, outside the lines Jet
                       Force Gemini's rt64 patch changes
rt64 b910d4d           SkipBuffering's drawing frame (drawingWorkloadId) an atomic, set in one statement: in a block
                       of its own, WWF No Mercy's union merge with its own block beside it kept the closing brace both
                       end with once
rt64 09fc5c7           RT64_INTERPOLATE_RECT_SCROLLS: 04b4dd1's two look-alike searches compare two rects of this
                       frame by their own tiles (sameLookNow, sameTilesIn): sameLook() took the second for one of the
                       frame before and read its tiles there, past their end when this frame had more. Excitebike 64
                       on Direct3D 12, a 4K target at 120 Hz, Canyon Chasm: the workload thread crashed 15 s into the
                       race in 4 of 24 runs, 0 of 16 after
rt64 954f5a9           RT64_INTERPOLATE_RECT_SCROLLS: a rect's nearest moved look-alike of another size is found once
                       for it, not again for each rect of the frame before: cubic in the frame's rects, Mario Party's
                       Memory Match intro (about 300 strips a frame) took 35-60 ms a frame, now about 6 ms
rt64 a4d1a64           a coordinate with an extended origin on the left half or the centre already on the centered
                       picture's grid of whole N64 pixels stays on it: snapped down to a multiple of the scale less the
                       target's misalignment, it went a whole N64 pixel left wherever the picture doesn't start on a
                       multiple of the scale (3840x2160, 4096x2160, 2560x1440), and Mario Party's Slot Machine drew the
                       dimmed sides of its spotlight a pixel left of the light, a line undimmed and one dimmed twice.
                       Every build
rt64 a99c25b           RasterPS's snap of a 2D rect's UV to the native pixel takes fmod's result back by the scale
                       where it reached it: a GPU that divides with an approximate reciprocal (AMD RDNA3 under RADV)
                       gave the scale itself for a pixel on a multiple of 3x, 5x or 6x, a texel early, and drew thin
                       lines through 2D art (1080 Snowboarding: Recompiled's own fix). Every build
rt64 9ee5e0d           ... done before upstream's fmod line instead, which stays as it was: the position is first taken
                       down by whole native pixels to below the scale, a remainder within 1/64 of it none, so that fmod
                       can't wrap. DXIL's fmod (frac(x / y) * y) with an approximate reciprocal gave a hair less than the
                       scale, as every GPU does for a Manual scale that rounds up as a float (3.2), and a recomp's own
                       fmod line (its own derivatives) now takes the fix in by itself. Every build
                       0eaafd0 names its locals apart from a99c25b's subPixel, which a recomp that carries a99c25b's
                       lines declares beside them: 1080 Snowboarding's every RasterPS shader failed to build
RecompFrontend 96408a6 recompui::opening_window_size(w, h), the size a game's window opens at when no --window gave
                       one, for its create_window: the desktop's shape under Aspect Ratio Expand (4:3 at least), 4:3
                       under Original, at most 1200 tall and inside the display's usable bounds (85% of their height,
                       95% of their width). The template's 1600x1200 showed a 4:3 picture with Expand on, and runs
                       past a 1080p screen. Desktop only: a page's canvas is the page's. Nothing calls it until a
                       game's create_window does.
                       39adfa3 and 03b9f63 move its declaration off the lines WWF No Mercy's own RecompFrontend
                       and Rush 2049's patches change
rt64 1e64a04           newestFrameFirst (af30e27): a game frame's presents after its first are counted from the refresh
                       they waited for, not from when they went out, which is their draw later: every period was the
                       draw longer, so Mario Party 2 at Manual 120 Hz presented 116-118 a second, and 75-80 with
                       RT64_FRAME_DUMP's readback in the draw. Desktop builds only, as the option
rt64 850ed55           RT64_INTERPOLATE_RECT_SCROLLS: the group pass's shared move counts only the rects that drew,
                       not one wholly outside its scissor. Mario Party 3's Vine With Me draws a canopy row as four
                       strips 150 wide on a scissor 320 wide, the last past its right edge, and where a row scrolled
                       2 pixels past a strip (-149 to -1) the step of 148 took four strips onto a look-alike and the
                       row's own step three: the frames between drew the canopy up to 111 pixels left, twice a race.
                       Direct3D 12 at 4K and 120 Hz: 20 strips at each wrap 74 / 37 pixels off before, none after
rt64 a60599a           Refresh Rate Original: each present waits for a slot a game frame after the last one's
                       (PresentQueue::waitForOriginalSlot()), on Windows in the middle of a refresh as DWM times
                       them, and a frame drawn late moves the slots after it rather than being followed by a short one.
                       Nothing spaced them before, so a 30 fps game at 120 Hz held frames 5 refreshes beside 3: per
                       25 s, Excitebike 64's race 33-103 such pairs before, 5-12 after (its own runtime patch until
                       then), Mario Golf's intro 0-54 before, 1-7 after. Only on a display at 1.5 times the game's
                       rate or more. Desktop builds only
rt64 73e28b1, 14f58c5  RT64_INTERPOLATE_RECT_SCROLLS: a raw TMEM tile's sampled hash is taken from what the call's
                       rects span as the game drew them, not as the scissor cut them, so a rect the screen's edge cuts
                       hashes alike every frame. Mario Party 3's Awful Tower sky: strips crossing line 240 sampled a
                       row more or less each frame and went unpaired, opening a black seam between its two pictures.
                       4K climb: 771 of 1962 moved strips unpaired before, none of 2645 after. drawRect keeps the
                       drawn bounds itself, so ports' patches to updateCallTexcoords still apply
rt64 707ac48           RT64_DROP_FOR_DRAWN_PRESENTS: a desktop build can drop a present for a newer one only once
                       the newer one's workload is done, as b173eb3 made a page do. Deciding it as a present is taken,
                       before its workload, a desktop game whose workloads end after its next present comes dropped
                       every present: Mario Party 2's Coffin Congestion on Direct3D 12 at 120 Hz showed nothing for
                       18 s while it ran on. There with 8x MSAA and 2x downsampling (RTX 2070), workloads 9-11 behind
                       for 8 s in both: the picture changed 3.5 times a second and held 7.9 s before, 25.3 a second
                       and at most 0.46 s after. The web decides as before
rt64 47b62d0           quit: every RT64 worker thread is stopped without a lost wakeup, on every build. The shader
                       compilation, texture stream, texture upload and buffer upload threads, and the workload and present
                       threads, were told to stop without the mutex their wait holds, so one that had just found nothing to
                       do slept through the notify for good and the quit hung on its join, every thread asleep: Mario Party
                       2's Linux build told to end with SIGTERM, and a window's close the same way. Each stop is now set
                       under that mutex: the texture and buffer threads' by their own destructors, which also set them to
                       running before their thread starts, so an early stop isn't overwritten by the loop; the shader
                       compilation, workload and present threads' by Application::end() before their destructors join them,
                       whose own code is as it was, so the ports' patches over it keep applying. A frame held for a round
                       of prebuilt shaders is let go rather than waited out
rt64 67b418b           Texture filter: textureFilter.forcePoint starts false. 06543e1 left it unset and the constructor
                       sets only upstream's fields, so a recomp that drives RT64 itself and never sets it (Rogue
                       Squadron's) drew some draws point-sampled, and its prebuilt shader list missed them
rt64 08e74e2           TMEM regions: an RGBA32 load discards the regions it overwrote in TMEM's upper half too, where
                       insertRegionsTMEM() tags them; palette loads split those into fragments nothing removed, so
                       the list grew without bound and slowed every texture load (Mario Party 3's board after a
                       few turns: 34,032 entries, 30 -> 4 frames/s; 11 entries and 30 frames/s with this)
rt64 a65feaa           RT64_INTERPOLATE_RECT_SCROLLS with RT64_SUBPIXEL_TEXRECTS: at another scale a rect's corners are
                       compared without the row a top inside a pixel adds, itself a pixel's texels, there in one frame
                       and not the next as a zooming rect's top moves between a quarter pixel and a whole one: Mario
                       Party 2's GOAL and MISS! banners, strips of one picture zooming every game frame, lost a strip
                       2.94 texels off against the 2.59 its pixels span, and the frames between tore the banner into
                       bands (1.72 at most without the row)
rt64 3032dc0           RT64_INTERPOLATE_RECT_SCROLLS: rects pair by the tile fields the RDP samples (with a mask of 0 it
                       clamps whatever the mirror bit says, and a palette matters only to a 4-bit texture); one at
                       another scale pairs by its centre moving less than its longer side and half the scissor, its
                       corners within a texel more; one given a move from those it meets moves each edge as theirs do,
                       so it grows with them; and one cut at an edge with its texels where they were keeps them a pixel
                       and there: Mario Party 3's message boxes, file select and title picture held for a present where
                       the frame between should have moved them halfway, and a box whose strips the game split anew drew
                       ticks along its top
rt64 35ef716           RT64_INTERPOLATE_RECT_SCROLLS: a 4-bit tile's palette counts only when drawn through the TLUT:
                       Mario Party 2's MISS! banner draws its outline, a 4-bit intensity picture with the TLUT off,
                       with palette 1 in some game frames and 0 in others, and the frame between drew it a step ahead
                       of the letters
rt64 262c25f           RT64_INTERPOLATE_RECT_SCROLLS: a rect of colour of another size than its look-alike before it
                       pairs when each edge stayed or is and was on an edge of a textured rect given a move, so a
                       frame of colour around a zooming picture grows and shrinks with it: Mario Party 2's star wipe
                       into a board showed a square ring of the board between the star and the white around it
rt64 7812a41           RT64_INTERPOLATE_RECT_SCROLLS: two rects paired at another scale that meet here and did not
                       meet before are drawn meeting between, and a zooming picture whose rect of colour of the frame
                       before is gone is drawn where the game put it: Mario Party 2's speech box, its strips re-cut as
                       it shrinks closed, showed a row of what is behind across the text at each join, and the star
                       wipe's last frame between showed the board above and below the star
rt64 dd67e5e           RT64_INTERPOLATE_RECT_SCROLLS: a mask a clamped tile never reaches (no shorter than the tile)
                       pairs as no mask, as it samples: Mario Party 3's Story Mode setup draws its character cloud as
                       clamped strips 136 texels wide with a mask of 1024 in some game frames and none in others, and
                       the cloud's body stepped at the game's rate while its puffs glided (on screen 86% of moving
                       rects glided across the setup before, 96% after with the game's own lift of the cut clouds)
rt64 a4220cd           RT64_INTERPOLATE_RECT_SCROLLS: two rects at another scale compare their tiles and corners from
                       each tile's start, a tile as wide and tall whose start moved with the rect's texcoords sampling
                       the same texels: Mario Party 3's Story Mode setup starts each puff of its level cloud's tile
                       somewhere else every game frame (27 texels in, then 54), and those puffs stepped at the game's
                       rate while the cloud slid in and shrank
rt64 1af47e0..e0fda33  newestFrameFirst (af30e27): a game frame's presents are planned a steady period apart at the
                       game's measured frame rate, on Windows each in the middle of a refresh as DWM times them, not
                       counted from when the frame was drawn, a few ms earlier or later each frame: Mario Party 3 at
                       120 Hz on Direct3D 12 presented 6.8-10.2 ms apart (p1-p99) and a board's 95 s had 25
                       refreshes with two presents and 206 with none, its panning jittering; 7.3-9.5 ms, 0 and 127
                       after. Desktop builds only, as the option
rt64 397a45e           ditherNoise.consoleStrength (EnhancementConfiguration::DitherNoise), 0 by default: above it,
                       every draw that asks the RDP for noise dithering (G_CD_NOISE) gets the noise passes, 3D as well
                       as rects, a depth-tested one through three pipelines that test depth and write none, its noise
                       one value per console pixel for each channel, that many times upstream's range and new each game
                       frame (seeded by the workload's id, the same in the frames interpolated from it). Upstream draws
                       noise only on rects that neither test nor write depth, one value per output pixel, so Mario Party
                       3's Millennium Star bursting in its opening story (3D rays and flash) drew smooth where a console
                       or an emulator shows grain (n64hub/mario-party-3-recomp#426). On every build, as an option a game
                       sets (RecompFrontend 272970f): at 2 a patch of the burst's grain, at a console pixel's scale, is
                       an emulator's within 2%
rt64 912fd87           the console's grain (397a45e) keeps to its own lines, so a port's own rt64 changes still apply
                       over it: resetFramebuffers is upstream's again (a framebuffer takes the grain and its frame from
                       its workload, DrawParams::curWorkload), a 3D draw's noise is set where every call's is cleared,
                       away from the scissor, the depth-tested pipelines are made before the others and kept after the
                       uber shader's members, the call's depth flag sits by groupNearer, and the settings window's slider
                       is gone. Drawn the same
rt64 db44919           the console's grain away from the lines ports patch: its frame values and depth-tested pipelines
                       are set below the vertex counts, and one block after the scissor gives a 3D draw its noise and
                       any draw its depth-tested passes, so nothing is added where every call's noise is cleared. It
                       picks the 3D draws by their projection, not the draw call's type, which until the switch is
                       the previous call's
rt64 0ae900a           the console's grain leaves the dither block as upstream has it: each call's noise passes, a
                       depth-tested draw's or upstream's, are picked at the top of drawCallTriangles, and the
                       depth-tested pipelines sit after the uber shader's noise members, so Rush 2's and Rogue
                       Squadron's own rt64 changes apply over it unchanged. Drawn the same
rt64 506edbb           the console's grain's depth-tested noise pipelines sit above the uber shader's three noise
                       members, after pipelines[8]: Jet Force Gemini's own rt64 patch adds its pipelines right after
                       them, with firstPipelineMutex as its context
rt64 a00c5de           a textured rect left unpaired whose texels changed pairs with the one rect of the frame before
                       of its size and scale set up the same way but for its texels, within four of its longer sides,
                       where no other rect of either frame is set up so: an animated sprite's next picture, drawn
                       between there and here with this frame's texels, nothing of it sliding
rt64 8e8cbd0,          d3d11.dll loaded as the D3D12 interface is made and held for the run, on every Windows build:
1f02efa                a capture hook that copies the swap chain's pictures through D3D11On12 (OBS Studio's Game
                       Capture) takes d3d11.dll with no reference of its own when something else has it loaded, so a
                       file dialog's Direct2D unloading it left the hook's next copy to crash the present thread
                       (n64hub/turok-3-recomp#76). 1f02efa loads it just after the interface, clear of the #ifdef
                       line Rogue Squadron's RT64 writes as _WIN32
rt64 51c99df           a picture drawn as strips of textured rects pairs strip by strip: a strip overlapping the one
                       it meets by up to two texels meets it, each edge of a rect that follows moves as the rects
                       sharing that edge did, and a strip whose texture was cut a few texels wider or narrower, at
                       one end in either frame, pairs with the unused strip of the frame before by its texcoords
                       (Mario Party 3's Ridiculous Relay's scenery columns at the screen's edges)
rt64 cdd1a72           a textured rect doesn't pair with a look-alike of its size farther off than its shorter side
                       when either has one a quarter pixel larger or smaller within a quarter of that way: a row of
                       strips whose width isn't a whole number of quarter pixels has two sizes in turn, and each strip
                       takes the other as the row scrolls (Mario Party 3's Vine With Me's canopy at 2048x1080, drawn in
                       blocks in a frame between)
rt64 2c60481,          a tile copy of a multisampled 8-bit target that is read as IA8 takes the target's first sample,
7b1cb0f                not the resolved average: two bytes' average isn't the average of their halves, so a shape's
                       outline got an alpha of its own (Turok 3's enemies' shadows, black dashes round a grey shape
                       with MSAA on). With MSAA off, as on a page, nothing changes
rt64 5ac58ee           a tile's pair key, the top five bits of a G_SETTILE's second word, which the RDP reads nothing
                       from: a port sets them where a textured rect isn't the one of the frame before it looks like,
                       and rects of tiles with different keys never pair. The fields the Mario Party ports used for it
                       (a mirror bit, the palette, a mask past a clamped tile's end) are ones matchRectScrolls no
                       longer compares, so their shaken backdrops had black lines between strips again (Mario Party 2's
                       Honeycomb Havoc and Grab Bag, n64hub/mario-party-trinity-recomp#327). And a strip rounded a
                       quarter pixel longer or shorter pairs with itself past its own height, as one of the same size
                       does (Rainbow Run's sky), and a scaled strip the screen's edge cuts pairs though its corners
                       there differ (Totem Pole Pound's winner)
rt64 b758353           an unpaired textured rect takes the one rect set up like it in the frame before as itself with its
                       next picture (a00c5de) no farther off than its own longer side, and past that only where a paired
                       rect it overlaps moved as far: a sprite the game puts elsewhere as its picture changes was drawn
                       halfway there (Mario Party 3's Ridiculous Relay's button to press, flashing over the player)
rt64 d5be5f6           a strip whose texels changed as its picture was scaled pairs by the strip drawn next to it that it
                       meets, and strips pair with their tile's window where it was before any pairs from its tile's
                       start: a speech box growing or shrinking tore for a frame between where its text changed (Mario
                       Party's game settings, n64hub/mario-party-trinity-recomp#334)
rt64 06f4de5           Framerate Original's present slots (a60599a) are on the refreshes of the window's own display when
                       there is more than one, timed by a thread that waits for its vertical blanks (DisplayRefresh):
                       DWM times one display for every window, so beside one at another rate the slots had no refresh to
                       sit in, drifted, and near a refresh's edge frames were up 1 and 3 refreshes in stretches. Mario
                       Party 3's hub at 30 on a 60 Hz display beside a 120 Hz one, 45 s a play: 96, 32 and 0 of 1350
                       frames not up 2 refreshes before, 12, 0 and 0 after (the 12 drawn late). Windows only
                       (n64hub/mario-party-trinity-recomp#334). Framerate Display's presents: 50f1782
rt64 97d8455           RT64_SKIP_PLACE_SWAPS: a mesh that keeps changing steps for one frame, not for as long as it
                       changes: one left unpaired had just come to the next frame, which left it unpaired again, and
                       the wall lines and compass of Turok 2's map, vertices its CPU moves, stepped at the game's rate.
                       It is paired when its vertices moved as one from its candidate's (verticesMoveAsOne, the test
                       matchTransform's own vertices go through, moved out of it), and that one's did the frame before
                       (TransformMap's verticesMoved), and neither is a mesh the other frame draws too: Turok's crates
                       are two models a few units apart, which pass that test for each other. A map line that comes or
                       goes is another count of vertices: c138024
rt64 c138024           RT64_SKIP_PLACE_SWAPS: a map drawn in one call moves with the turn as its lines come and go.
                       Turok 1's outline and compass are one call, whose triangles, and so its hash, change as the
                       player turns: nothing in it was paired, and the map held for 3 of 4 pictures at 120 Hz. A call
                       that is the only one of its kind in both frames, whatever its triangles, has each matrix tried
                       with the one at its place: kept if its vertices are the same, moved as one, or are mostly the
                       same points. Not a call that draws a mesh twice (Turok 2's blocks of level), where one piece
                       less pairs the rest with their neighbours. The vertices after the last shared one, which the
                       CPU turns (the map's arrow), are moved in matchTransform when they moved as one
rt64 50f1782,          newestFrameFirst: a plan on the display's refreshes (1af47e0..e0fda33) stays where a late frame
15b3c5d                moved it, and is on the window's own display's with more than one (06f4de5). A late frame moves
                       it on by a refresh, and that refresh of spare made the workload thread draw the next game frame
                       with one frame less (frameReduction), unplanned, which put the plan back at the edge, late
                       again: 30 fps at 60 Hz kept frames up two refreshes, or never did, as the game's start fell.
                       Now the plan moves back a refresh itself, once 10 s of frames were drawn that much early. Mario
                       Party 3's hub on Direct3D 12, refreshes without a new frame: at 60 Hz, frames drawn at the
                       plan's edge, 102, 19 and 119 of 1800 before and none after; at 120 Hz 35 and 16 of 5400, then 13
                       and 4. A frame at the edge is shown up to a refresh later. Desktop builds only, as the option.
                       15b3c5d puts its setting last in WorkloadConfiguration, where DKR-R's own patch merges with it
rt64 6a0e6b9,          RasterShaderCache: a shader thread quick to start no longer ends as it begins. The constructor
c632767                cleared the thread's flag after starting it and the thread set it itself, so one that got there first
                       was told to stop and was still counted as busy: waitForAll() waited for it forever, and a change of
                       anti-aliasing froze the picture. The constructor now holds the queue's lock while it starts the
                       thread, which takes it once before it sets the flag. Upstream's bug too. c632767 leaves the lines
                       DKR-R's own RT64 patch changes (the same fix) and Rogue Squadron's adds to as upstream's
rt64 9401402           Framerate Original's present slots (a60599a) across a late frame: the game's rate reads unknown
                       for the few frames after one, which skipped the slots and started them again; they keep the last
                       known rate's, for 8 frames at most. And the slots a late frame moved stay moved at 60 Hz too: a
                       refresh there was past the wait that moved them straight back, so each 3-refresh frame was
                       followed by one of 1. Five recorded plays of a Mario Party 2 minigame on two displays, at 60 and
                       120 Hz, their 22,000 frames' draw times through the old rule and the new: 345 frames not up their
                       2 or 4 refreshes before, 168 after, most of them the late ones. Desktop builds only
                       (n64hub/mario-party-trinity-recomp#334)
rt64 6574c72           RT64_GAME_FRAME_WORKLOADS: a game known to end each frame with a workload that draws nothing stays
                       known so until three frames end otherwise with no eight in a row between, not one, and a frame such a
                       game left unfinished (no such workload, fewer that draw than the frame before) isn't shown. Mario Party
                       Trinity's scenes that begin in the framebuffer the last one ended in had their first frame cut at
                       its first task of three and now and then shown so, and a scene's last frame, left at its first
                       task, was shown without the black cover over it. Recorded plays: 17 frames cut and 4 unfinished
                       ones shown in 40,800 before; none cut and none of 3 unfinished ones shown in 32,600 after
                       (n64hub/mario-party-trinity-recomp#425)
rt64 60b4748           presentation.gameSpeed (1 unless a game sets it): how many times as fast as its console a game
                       runs, as in a fast-forward, which multiplies the rate its frames are interpolated and presented
                       by. Counted from the VIs a frame takes, a game three times as fast still read 30 a second, and
                       four frames were interpolated over 33 ms on a 120 Hz display for each game frame of 11 ms.
                       newestFrameFirst's plan also takes game frames of one present on a display less than twice as
                       fast as the game. Mario Party 2's Bumper Balls three times as fast at 120 Hz on Direct3D 12: 42
                       of its 90 frames a second shown before, 71 presents a second and 45 gaps of more than 20 ms in 3
                       s; 89, 114 and 2 after
rt64 2247dbe           Application::memoryPutBack(droppedFramebuffers), for a game whose memory was put back to an earlier
                       copy (a rewind's step, a loaded state): the game frame being gathered ends there, so two steps
                       are no longer joined into one frame, and the framebuffers the caller names are dropped, so they
                       are read from RDRAM again. presentNextScreen() has the next VI shown even where its registers are
                       the last one's: a rewind's steps are an even number of frames apart, so each is drawn in the same
                       one of a game's two framebuffers. Mario Party 1's rewind showed 16 new pictures a second without
                       the frame's end, and flat, untextured water in some of them; 60 and none with it
rt64 3176824           a game that has shown no new game frame for 100 ms presents its last one again at each present, held
                       from the workload thread, on every build: a present of a frame already shown shows nothing, and
                       the frontend draws and takes input only in one, so a menu over a game that waits (a netplay match
                       held for a player who has gone) never came on
rt64 4792d39           a rect at another scale whose tile has a pair key (LoadTile::pairKey, a port's word that it
                       is one sprite from frame to frame), and that is the only one of each frame with those tiles,
                       pairs up to four times its longer side away, as one at the same scale does. It was held to one
                       side (7d2a331): the digits on the boxes the Lakitus carry into Mario Party 3's Mario's Puzzle
                       Party, 5 to 20 pixels tall and growing, move up to 2.3 times that a game frame, and shook in
                       their boxes. A rect without a key pairs as before
rt64 58c024f           newestFrameFirst: a planned game frame's first present is drawn, workloadMutex let go and the
                       present's id told, and only then waits for its refresh (1af47e0 slept with the lock held). The
                       workload thread draws the interpolated frames with that lock and counted the wait as time they
                       took, so a GPU with little to spare skipped ones it had the time for
                       (n64hub/mario-party-trinity-recomp#900). Mario Party 2's Tile Driver on an RTX 2070, Direct3D
                       12: 92-93 presents a second at 120 Hz before, 98-102 after; at 60 Hz with each draw made longer,
                       until the GPU barely kept up, 34-39 before and 44-46 after
rt64 3a8dc23           on a page, a frame past the interpolated targets (8a2c6a7) no longer waits for its target's frame
                       to be presented while a thread is in WorkloadQueue::waitForIdle(), but skips the rest, as it does
                       for a newer workload. Application::memoryPutBack() calls that on the thread that queues the
                       workloads and the presents, so where no present of the frame was queued yet neither went on.
                       Mario Party Trinity's page, which puts the memory back under a blanked screen as it goes from one
                       game to another, stopped for good so, uncapped, in about every second start of a board
rt64 99fdd5a           3a8dc23, placed where a port's own patch to the lines beside it still applies
                       (JetForceGemini-Recomp-web's patches/web/rt64.patch); it does the same
rt64 19c33fe           a draw whose rgbDither is noise gets it in its own draw: RasterPS adds it (ditherNoise()), where
                       the draw was drawn again with a pipeline that adds noise and again with one that subtracts it,
                       with the console's grain (397a45e) every such draw, the 3D ones too. An alpha-blended draw that
                       gets it writes its color multiplied by the blend factor already, blended with ONE, so the noise
                       is as strong at any factor, as the RDP adds it after it blends; the ubershader blends every draw
                       so. Upstream's three pipelines and passes stay, never drawn, and the grain's three as a
                       declaration: ports' own patches change the lines beside them. Mario Party 3's party setup with
                       the grain on took 2.8 million GPU cycles a frame and takes 1.7, with it off 1.2 both ways
                       (n64hub/mario-party-trinity-recomp#974)
rt64 c2cf6f3,          the textures a scene change evicts are deleted a share at a time (1/32 of those waiting and two
cb4fea0, 9b1df83       more each time the last lock goes), with textureMapMutex released: all of them went in one
                       frame with it held, which stood the display list and the draw thread still where a deletion is
                       slow. A texture used again moves in the access list by splice(), and a run of draws with the
                       same texture is found once: TextureMap::use() keeps the entry it found last until evict() (not
                       createGPUTiles(), nor the line that sets textureIndex: games' own patches change the lines
                       beside them, which made cb4fea0 clash with Conker and SSSV). Mario Party 3, menus to two
                       minigames, on a desktop's Direct3D 12: at most 105 textures and 0.47 ms at once, now 6 and
                       0.11 (n64hub/mario-party-trinity-recomp#986)
rt64 5546928, a3f1023  RT64_FLAT_DRAW_PARAMS: RasterVS reads a draw's render indices and tiles and hands them to
                       RasterPS as flat varyings, where RasterPS read them from buffers for every pixel; a draw with mip
                       LOD, dynamic tiles or TMEM to decode still does (13 varyings, so never on the web). With or
                       without it, a specialized combiner in 0..1 loses its wraps and clamps, and a tile's texture index
                       is uniform without mip LOD. preprocess_shader() passed only the first option on: fixed. RTX 2070,
                       Mario Party 3's party setup, GPU cycles a picture: 1.35M to 0.96M on Direct3D 12, 0.975M to 0.920M
                       on Vulkan (n64hub/mario-party-trinity-recomp#987). a3f1023 keeps
                       the lines Rush 2, SSSV, Snap and Rogue Squadron patch as they were, with macros and copies
rt64 1d07263, a9f2814  two rects paired at another scale are held together only where they share the whole edge
                       (n64hub/mario-party-trinity-recomp#977)
rt64 2f23d96           RT64_INTERPOLATE_SCISSORS: a scissor that slid under a viewport that stayed is drawn between its two
                       places in the frames between (matchSceneScissors()): a paired scene's scissors pair in the order
                       it first draws under each, and one with an edge that moved more than 16 pixels, or whose
                       viewport changed or camera cut, stays where the game put it. A fill's edges on it move along.
                       Mario Party 1's Bowl Over, whose view splits in two as the line between them comes down, stepped
                       there once a game frame (n64hub/mario-party-trinity-recomp#998). RT64_FRAME_LOG has a line a game
                       frame, FR: how many frames it is drawn in, and the rate the VIs time the game at
rt64 b0cdb20, 64876db  a pair of framebuffers that draws only left of the image, reaching into its first row alone,
                       writes none of it: its right edge, below 0 under a scissor that starts left of the image, was
                       taken as an unsigned width, a row of about 2 GB read past the end of RDRAM. Mario Party 3's Hand,
                       Line and Sinker crashed so in a 4:3 window, as the S of its START came in over the picture's top
                       left corner (n64hub/mario-party-trinity-recomp#1011). 64876db keeps the lines 1080 Snowboarding,
                       Rogue Squadron and Jet Force Gemini patch as they were
rt64 983e3f1           a desktop build's 64 workload slots trim their framebuffer pairs, projections and game calls too, as
                       971496a does on the web, and their vertex, tile and transform lists and framebuffer copies with
                       them (Workload::trimDrawData()), one use of a slot in 8: kept at the most any frame made them,
                       each scene with a longer list added up to 64 times that for the rest of the run. Mario Party
                       Trinity, a party of 22 minutes: 441 to 499 MB held, up and down with the scene, where it was 669
                       (n64hub/mario-party-trinity-recomp#1011). A shader's compile and link release DXC's result,
                       about 7 MB over 500 shaders
rt64 dbdbc66, 874cc7b  a rect left without a pair that lies on a picture paired at another scale pairs with the rect of
                       the frame before whose edges are where that picture's change takes them, within two pixels, however
                       far it moved: Mario Party 2's speech boxes open with a small arrow in the corner, which was drawn at
                       its next place outside the box (n64hub/mario-party-trinity-recomp#977)
rt64 db14898, a405fb7  interpolated frames are not skipped for time a frame only waited: the waits for the present queue are
                       left out of a frame's draw time (waitForPresents()), on a page too. On a desktop, a game frame's last
                       present left out because the plan ran ahead is settled before the sleep, not at the refresh, which the
                       next frame then missed, and a present that waits for workloadMutex goes before the workload thread's
                       next frame. Mario Party 2 at 120 Hz on an RTX 2070: 115 presents a second, where it was 89
                       (n64hub/mario-party-trinity-recomp#988)
rt64 dd060f9           RT64_INTERPOLATE_SCISSORS: a viewport that moved with its scissor slides too, within the same 16
                       pixels, by the matrix its vertices take and its clip (ProjectionProcessor::process()), and so
                       does a scissor edge placed by a gEXSetScissor origin, judged where it is drawn and not by its
                       numbers, as the game's patch may place it from another origin in the next frame. 2f23d96 left
                       both where the game put them: Mario Party 2's Shell Shocked ends with the winner's quarter
                       growing to the whole screen, its viewport with its scissor in 4:3 and its inner edges by their
                       origins in a wide window, and the lines between the views stepped once a game frame
                       (n64hub/mario-party-trinity-recomp#978)
rt64 6789ffc           RT64_INTERPOLATE_RECT_SCROLLS: matchRectScrolls looks for a rect's pair among the rects with the
                       same hash of their tiles (tilesKey(), over what sameTilesIn() compares), not among all of the
                       frame before in each of its passes, whose time grew with the square of a frame's rects. The pairs
                       are the same: a hash's rects are looked through in the order they were drawn. A field
                       sameTilesIn() stops comparing, or compares more loosely, has to leave the hash too. Mario Party's
                       Memory Match opens with 300 rects a frame, which took 165 ms of every second on a desktop CPU,
                       and takes 35 (n64hub/mario-party-trinity-recomp#1105)
rt64 2f3b66e,          on rt64-web's branch past-8bd2cf1, for a recomp on rt64 at or past 8bd2cf1, which takes
42bbd40                rt64-shared.patch (patches/moved.txt): upstream merged into the web at 8dea777, rt64 main at
                       d9817c6 (a5e23b0's message says what it brought: a 16-bit fill rect's coverage, #260;
                       inverted VI regions, #264; two shader headers moved to src/shared/, 8bd2cf1), then its
                       ex-viewport-aspect branch at 7efd610, the rt64 Mario Kart 64's upstream pins (a viewport's
                       aspect and a screen area set by the game, for its split screen)
rt64 8428331           past-8bd2cf1: the web's reads of the RSP viewport use curViewport, as upstream's do since
                       e2ce9e4
rt64 4a21dfe           past-8bd2cf1: main merged in at dd67e5e (a mask a clamped tile never reaches pairs as none)
rt64 c51b49c           past-8bd2cf1: main merged in at a4220cd (a tile window moved with its texcoords pairs at another
                       scale)
rt64 29ecad2           past-8bd2cf1: main merged in at 397a45e (the console's grain), so RecompFrontend 272970f builds
                       on either side
rt64 c3894d7           past-8bd2cf1: main merged in at 912fd87 (the console's grain on its own lines)
rt64 f2c0bf4           past-8bd2cf1: main merged in at db44919
rt64 7b09cfe           past-8bd2cf1: main merged in at 0ae900a
rt64 f17d902           past-8bd2cf1: main merged in at 506edbb
rt64 0be9dda           past-8bd2cf1: main merged in at 8e8cbd0 (d3d11.dll held for the run, and a00c5de)
rt64 aebb20b           past-8bd2cf1: main merged in at 1f02efa
rt64 c35851f           past-8bd2cf1: main merged in at 2247dbe (a copy of the game's memory put back)
rt64 83570dd           past-8bd2cf1: main merged in at 3176824 (menus over a game that waits)
rt64 e6cf8b1           past-8bd2cf1: main merged in at 4792d39 (a keyed sprite farther at another scale)
rt64 7a1170b           past-8bd2cf1: main merged in at 58c024f (a planned first present waits without the lock)
rt64 5e68a68           past-8bd2cf1: main merged in at 3a8dc23 (waitForIdle and the interpolated targets)
rt64 085b205           past-8bd2cf1: main merged in at 99fdd5a
rt64 4584850           past-8bd2cf1: main merged in at 19c33fe (noise dither in the draw itself)
rt64 cab82f1           past-8bd2cf1: main merged in at 9b1df83 (evicted textures deleted a share at a time)
rt64 6d488b6           past-8bd2cf1: main merged in at 5546928 (a draw's tiles handed over by the vertex shader)
rt64 6cac684           past-8bd2cf1: main merged in at 2f23d96 (a slid scissor drawn between its places, and rects
                       paired at another scale)
rt64 2d47473           past-8bd2cf1: main merged in at 64876db (a pair drawn left of the image alone)
rt64 3682ded           past-8bd2cf1: main merged in at 983e3f1 (a desktop's workload slots trimmed)
rt64 6d5d67d           past-8bd2cf1: main merged in at a405fb7 (interpolated frames not skipped for a wait, and a rect on a
                       scaled picture)
rt64 826bb94           past-8bd2cf1: main merged in at dd060f9 (a view that grows slides with its viewport)
rt64 a364829           past-8bd2cf1: main merged in at 6789ffc (rects looked up by their tiles)
rt64 146d329           past-8bd2cf1: main merged in at 92f8dc6 (an early D3D12 loss goes on with Vulkan)
N64ModernRuntime       wait_for_resumed throws thread_terminated itself, not through osDestroyThread: built with
ce47018                /EHsc (CMake's default for MSVC and clang-cl), a call to an extern "C" function is taken never
                       to throw, so clang-cl dropped _thread_func's catch around its first wait, and a thread destroyed
                       or replaced before it was started ended a Windows build in std::terminate (0xC0000409): Super
                       Smash Bros.' VS Mode as computer players are chosen (n64hub/super-smash-bros-recomp#54)
N64ModernRuntime       on N64ModernRuntime-web's branch past-pfs, for a recomp on N64ModernRuntime at 6021a7d, a commit
f971795                of upstream's Controller Pak work, which takes N64ModernRuntime-pfs.patch (patches/moved.txt):
                       6021a7d merged into the web at 771eab2. Upstream's saves are ultramodern's there (save.cpp,
                       files.cpp) and its Controller Pak is its own (ultramodern/src/pfs.cpp), so the file-backed one
                       of 481338b and controller_pak_ports/banks are not on the branch; flash.cpp's page wrap is,
                       through ultramodern's save_read_ptr and save_write_ptr. Mario Kart 64's upstream pins 6021a7d
N64ModernRuntime       past-pfs: main merged in at ce47018 (wait_for_resumed throws thread_terminated itself)
aa00d5e
N64ModernRuntime       recomp::restart_game, for a program that called recomp::allow_restarts before its game started
8fdda1d                (LIBRECOMP_RESTART_GAME says a runtime has both): the running game starts again from its boot, in
                       the same window and with the same mods, its save kept. For netplay, whose copies all start from
                       the same state: a match picked in a menu of the game itself is past its boot. Nothing changes
                       for a game that doesn't ask, but a list of its live threads
N64ModernRuntime       past-pfs: main merged in at 8fdda1d (recomp::restart_game)
574ff75
N64ModernRuntime       recomp::restart_game clear of the lines recomps' own patches change: most of it is
d76aeb3                ultramodern/src/restart.cpp, threads end through their context's `running`, and the graphics
                       and timer threads get no action of their own. The behavior is the same
N64ModernRuntime       past-pfs: main merged in at d76aeb3 (the same)
411239f
N64ModernRuntime       recomp::restart_game off threads.cpp and threadqueue.cpp too, which DKR-R changes in stages of
b8f1aff                its CMake build (the dkr-patches job stops at the first that fails)
N64ModernRuntime       past-pfs: main merged in at b8f1aff (the same)
6ecdaf4
N64ModernRuntime       quitting: recomp::start leaves rdram mapped and ultramodern::quit leaves the running game set. The
67d5d83                game's own threads are detached and still run then: one that touched rdram once freed was a
                       SIGSEGV, and one that started once the game was unset ended the program in std::terminate
                       (bad_optional_access)
N64ModernRuntime       past-pfs: main merged in at 67d5d83 (the same)
f7214db
N64ModernRuntime       quitting clear of the lines recomps' own patches change: quit() resets a copy, and the free of rdram
60f8d05                does nothing once a game has started. A recomp whose own patches end every thread first and leave the
                       game's status Quit still frees it
N64ModernRuntime       past-pfs: main merged in at 60f8d05 (the same)
c9178d0
N64ModernRuntime       quitting ends the process before its globals are destroyed: the game's detached threads and the timer
d450413                thread still run then, and one that read the message queue was a SIGSEGV. An atexit handler,
                       registered as recomp::start begins and acting only once it returned with a game started,
                       flushes stdio and calls _Exit(0). What a recomp registers with atexit in play still runs; its
                       globals' destructors, and what it registered before recomp::start, don't
N64ModernRuntime       past-pfs: main merged in at d450413 (the same)
9f979f2
N64ModernRuntime       select_rom makes the config folder before it stores the ROM, on every build: a ROM given on the
7426f31                command line on a first start was taken before anything had made the folder, so its copy wasn't
                       written and the game said the ROM was missing
N64ModernRuntime       recomp::game_state: a running game copied and put back, for a game that offers rewind or save
7035e10                states (librecomp/game_state.hpp). A game asks for it before it starts
                       (ultramodern::coroutines::request), and its threads are then coroutines on one host thread, whose
                       stacks can be copied; without it they are the host threads they were. It gives the parts of rdram
                       a copy holds and the runtime's own state (threads, timers, messages, loaded overlays, the save);
                       the game keeps the copies and says when. Mods' state outside rdram isn't in it, and there are no
                       coroutines on the web
N64ModernRuntime       recomp::game_state::written_pages: the pages of rdram written since the last call, so a copy
3acbc99                compares only those (GetWriteWatch on Windows, userfaultfd and PAGEMAP_SCAN on Linux 6.7 and
                       newer). False where the system can't tell, and the game compares all of it
N64ModernRuntime       past-pfs: main merged in at 3acbc99 (the same); the save's part is in ultramodern's save.cpp
01e9676
RecompFrontend 36d758b RECOMPINPUT_SINGLE_PLAYER_UNTIL_ASSIGNED: a game that asks for two players or more
                       (set_player_count_range(2, 2) as its 2P mode is chosen) is no single-player game while nobody
                       is assigned, so the UI opens Assign Players for it as upstream's (b560b73) does: Mario Kart
                       64's 2P menus never asked, its second player had no input and its character select waited
RecompFrontend 272970f renderer::set_console_grain(strength): RT64's ditherNoise.consoleStrength (rt64 397a45e) from a
                       game's option, set before the render context starts and taken before its next display list after,
                       as set_newest_frame_first is. 0, the default, draws as before
RecompFrontend 1381dee RECOMPINPUT_FAST_FORWARD, an option a game turns on (off on the desktop and the web alike): a
                       Fast-Forward input, listed after the N64's on the controls page and saved with them, last in the
                       GameInput enum so no other input moves. It starts unbound: the game gives it its defaults before
                       the profiles load, and runs itself faster while it is held (the Mario Parties, whose retraces
                       come three times as often). profiles::is_input_held(input) is whether any player holds an input
                       that is no N64 button, never while a menu is open. Then 72ca119, its lines moved off
                       the ones games' own patches change, and b5a5002, recompui built with the option too, or the
                       controls page, which it draws, didn't list the input
RecompFrontend 27e9d86 Install Mods, and a drop on the window, refuse a mod whose manifest names a game that isn't in
                       supported_games: the prompt says which mod and that it is made for another game, and nothing is
                       copied. It was copied into the mods folder and left out of the mod list with a line only in the
                       program's output. A texture pack without a manifest installs as before, and a package holding a
                       mod's builds for several games installs the one for this game without a word. Pages install no
                       mods
RecompFrontend f8fb0c8 RECOMPLAUNCHER_DATA: a game a launcher starts with it (RecompLauncher, Quiver Launcher) keeps its
                       settings, saves, mods and stored ROM, and RT64's log and inspector layout, in the folder it names,
                       inside the game's own, ahead of portable.txt and the per-user folder. Read wide on Windows, whose
                       getenv can't hold every name. Nothing is copied from the old folder; without it nothing changes, and
                       a page never reads it. Then b997e2f, its declaration moved off a line Space Station Silicon Valley's
                       own patches change
RecompFrontend 9306e4f RECOMPINPUT_REWIND, an option a game turns on (off on the desktop and the web alike): Rewind, Save
                       State and Load State inputs, listed after the N64's and Fast-Forward on the controls page, saved
                       with them and last in the GameInput enum. They start unbound, as Fast-Forward does, and the game
                       does what they ask
RecompFrontend c711304 set_game_speed(speed), RT64's presentation.gameSpeed (rt64 60b4748), for a game that runs itself
                       faster while Fast-Forward is held: from any thread, taken before the next display list. 1, the
                       default, changes nothing. RECOMPUI_GAME_SPEED is defined where the call exists
RecompFrontend 93c333f A menu stick stops repeating when it comes back to rest a little past the centre: the axis
                       that started the repeat ends it, on either side of the centre. The key to stop was worked out
                       from the rest value's sign, so a stick pushed up that rests a hair below went on scrolling until
                       the next press. A button's release ends only a repeat a button started. By KonataFB
RecompFrontend 9864d5e A controller opens the config menu with the button its player has set for Toggle Menu. With
                       players assigned, closing it read player 1's profile and opening it the pad's own, so a new
                       button set in another profile ("Controller (SP)") closed the menu and only the old one opened
                       it. Both go by the profile of the player holding the pad; one nobody holds by its own, or player
                       1's where it has none
RecompFrontend f4ae4d5 A rewind's steps and a loaded state are shown: rdram_put_back (N64ModernRuntime 7eef8a9) tells RT64
                       that the game's memory was put back (rt64 2247dbe), drops the framebuffers whose RDRAM the copy
                       changed, and has the next screen shown whatever its VI registers. With Rewind held the Mario
                       Parties showed 0 to 8 new pictures a second; 52 to 60 after
RecompFrontend 3b75029 An arrow key in the same frame as the key that opens a menu is ignored: the menu has the focus
                       before it is shown, navigation leaves out what isn't shown, and the focused element missing from
                       it was an exception that ended the program. Both keys reach one frame after a stall
RecompFrontend 87b2935 An arrow key with nowhere to go among a menu's elements is ignored: where the focused element is the
                       only one in its list, a key across the list's direction read a null element. It and 3b75029 are written as
                       in Rush 2 Recompiled's own patch to the file, so the two merge
N64ModernRuntime       where a timed wait ends late, no VI comes less than half a VI after the last, on a frame or on the
eaf4276, 0123a6e       timer: one could end late on the timer's tick and the next on a frame 0-2 ms behind it, and a game
                       that looks for a sound task once a retrace started none at the second. Mario Party 3 in headless
                       Chrome on Windows lost 20% of its sound so, a quarter of its VIs in such pairs. A VI already due
                       still comes at once, as delay_vis() makes those of a game's fast-forward. 0123a6e: clear of the line
                       recomps' own VI rates change
N64ModernRuntime       past-pfs: main merged in at 0123a6e (the same)
506c655
N64ModernRuntime       RendererContext::rdram_put_back(), which does nothing by default: recomp::game_state has the renderer
7eef8a9                called on its own thread once a copy is put back and RDRAM with it, before anything the game then
                       draws or shows, with the two framebuffers the VI shows now and next
N64ModernRuntime       past-pfs: main merged in at 7eef8a9 (the same)
e6b714f
N64ModernRuntime       before a game starts, no VI until the graphics thread has taken the last one's dummy frame. Where
ece5573                that thread was slower than the VIs the frames piled up, and a change of the settings came after them
                       all: 17.3 s for the full screen key on a desktop whose graphics card was busy, under 1 s now.
                       It waits at the end of the loop, clear of the lines recomps' own patches to the VI thread change
```
