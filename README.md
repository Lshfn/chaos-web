# CHAOS: The Software, in a browser

The 1991 DOS program *James Gleick's CHAOS: The Software*, by Josh Gordon, Rudy Rucker and John Walker, running in a web page. This is an unofficial web version of the authors' [free release 1.1](https://github.com/rudyrucker/chaos), which has the source code and user manual.

## Controls

- `1`–`6` opens a module from the menu.
- `Alt+X` (Option+X on a Mac), then `Y`, leaves a module.
- `F1` opens help inside a module.
- Click the picture to use the mouse, and press `Esc` to release it.

## Run it locally

```bash
python3 -m http.server 8765
```

Then open <http://localhost:8765>.

## What was changed

The CHAOS files are the unmodified contents of `chaos_executable_v1_1.zip`. `chaos.jsdos` is a zip of those files plus:

- `.jsdos/dosbox.conf`: DOSBox settings ([source](src/dosbox.conf)).
- `MOUSEFIX.COM`: a small helper that makes the mouse work ([source](src/mousefix.asm)). js-dos's DOSBox always reports zero for the raw mouse motion that CHAOS reads.

To rebuild it, unzip the CHAOS release, then:

```bash
nasm -f bin -o CHAOS/MOUSEFIX.COM src/mousefix.asm
python3 src/pack.py CHAOS src/dosbox.conf chaos.jsdos
```

After changing any file, also change `VERSION` in `sw.js` so returning visitors get the update. If you change `chaos.jsdos`, raise the `?v=` number in `index.html` and `sw.js` too, because js-dos saves its own copy per URL.

## Licenses

- CHAOS and the files written for this page: [GPL v3](LICENSE).
- `js-dos/`: unmodified files from [js-dos](https://github.com/caiiiycuk/js-dos) 8.5.4, [GPL v2](js-dos/LICENSE). It includes DOSBox ([js-dos build source](https://github.com/js-dos/dosbox)).
