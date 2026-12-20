# The front page's demo footage

`public/demo/` holds what the demo on the front page (`src/components/Tape.astro`) plays: `session.mp4` (the clips
one after another, no sound, 960×540), `frames.jpg` (a frame every half second, for the filmstrip) and `still.jpg`
(shown when motion is turned off). Made on a Mac with Apple's own video tools, no ffmpeg needed:

```sh
# 1. Join the clips: golf (its first 5.5 s), then skate (all of it). Makes out/session.mp4 and out/still.jpg.
swift make.swift out golf.mov 5.5 skate.mov
# 2. Make it small enough for a web page: about 1.4 Mbps, a keyframe every second.
swift squeeze.swift out/session.mp4 ../../public/demo/session.mp4 1400000
# 3. The filmstrip's frames, every half second, 256×144.
swift sprite.swift ../../public/demo/session.mp4 ../../public/demo/frames.jpg 0.5 256 144 0.55
cp out/still.jpg ../../public/demo/still.jpg
```

`make.swift` takes two clips; a third (the volleyball spike) needs one more `insertTimeRange` line in it. After
changing the footage, set `count` in `Tape.astro` to the number of frames `sprite.swift` prints.

Originals (Dec 2026): `~/Downloads/sitegolfclip.MOV` (12 s, the swing in its first 2 s) and
`~/Downloads/siteskateclip.mov` (3.6 s, the trick from 1.5 s to 3.5 s).
