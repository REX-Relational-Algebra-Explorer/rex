# Relational Algebra Explorer (REX)

```python
def printRex():
    print("""
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                                                  ____
       ___                                      .-~. /_"-._
      `-._~-.                                  / /_ "~o\\  :Y
          \\  \\                                / : \\~x.  ` ')
           ]  Y                              /  |  Y< ~-.__j
          /   !                        _.--~T : l  l<  /.-~
         /   /                 ____.--~ .   ` l /~\\ \\<|Y
        /   /             .-~~"        /| .    ',-~\\ \\L|
       /   /             /     .^   \\ Y~Y \\.^>/l_   "--'
      /   Y           .-"(  .  l__  j_j l_/ /~_.-~    .
     Y    l          /    \\  )    ~~~." / `/"~ / \\.__/l_
     |     \\     _.-"      ~-{__     l  :  l._Z~-.___.--~
     |      ~---~           /   ~~"---\\_  ' __[>
     l  .                _.^   ___     _>-y~
      \\  \\     .      .-~   .-~   ~>--"  /
       \\  ~---"            /     ./  _.-'
        "-.,_____.,_  _.--~\\     _.-~
                    ~~     (   _}               REX!
                           `. ~(
                             )  \\\\
                            /,`--'~\\--'~\\\\
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~""")
```


Purpose: REX is an education tool intended for the 4000-level Computer Science course 'Database Systems' at Rensselaer Polytechnic Institute. 
Developed in the Rensselaer Community for Open Source (RCOS) by:
- Konstantin Kuzmin (Professor)
- Javier Marin (Lead)
- Justin Lui
- Heman Kolla (Lead)
- Erwin Hitgano
- Bjourn Etienne
- Nathan Crawford
- Max Gammache
- Gabriel Sicurella
- Jacob Hebbel (Lead)
- Antonio Albanese

Discord: https://discord.gg/8bX8nZxb
GitHub: https://github.com/JMAR059/rex

## How to Run REX

## For Running With Docker:
This builds and runs the production version. Docker is the only thing you need: https://docs.docker.com/get-started/

From the root directory of the project:
```
bash scripts/run_docker.sh
```
Then open http://localhost:8080. Press Ctrl+C to stop it.

If you can't run bash scripts (for example, in PowerShell), run the Docker commands directly:
```
docker build -f docker/Dockerfile -t rex .
docker run --rm --init -p 8080:8080 rex
```

## For Development

### Frontend

This project was created with Vite + React JS, and uses Node.js 24.
To contribute to the frontend:
- Clone Repository.
- cd into 'website'.
- run 'npm install' to have all the required dependencies.
- run 'npm run dev' and follow the link to view the front-end.
- Create a PR!

Note. Work on a separate branch or on a fork!

### Backend

The backend is written in C++20 and compiled to WebAssembly with Emscripten.
The required version is in `.emscripten-version`.

The compiled files in `website/src/wasm` are committed, so you only need to rebuild them after changing the C++ code in `ra-engine`:
- With Docker (no Emscripten install needed): `bash scripts/build_wasm_docker.sh`
- With Emscripten installed: `bash scripts/build_wasm.sh`

To build the full website into `website/dist`, run `bash scripts/build_app.sh`. This needs both Emscripten and Node.js.

The backend can also be run by itself in the terminal, using the Makefile. See `docs/backend.md`.
