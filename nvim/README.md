# Neovim and Zig

The desktop installer runs `nvim/install.sh`. On Ubuntu x86_64 it installs
Neovim, Anyzig and AnyZLS under `~/.local` and clones
[my Kickstart config](https://github.com/hassannawaz1210/kickstart.nvim).
Keep `~/.local/bin` first on PATH. Existing binaries and configs are preserved.
For a standalone install, install `lldb-21`, `git`, `curl`, `build-essential`
and `unzip` first. Open Neovim once to install the plugins.

## Debug a Zig program

1. Run `zig build` in the project root. For a single file, run
   `zig build-exe main.zig -O Debug -fllvm`.
2. Open the source with `nvim`. Press Space then b on a line to toggle a breakpoint.
3. Press F5 and confirm the executable path. The prompt suggests the only
   file in `zig-out/bin/` when there is one.
4. Use F1 to step into, F2 to step over, F3 to step out and F5 to continue.
   F7 toggles the debugger panels. Space then Shift+B sets a conditional breakpoint.

If LLDB stops but locals are missing, use the LLVM backend in Debug mode.
For a build script, set `.use_llvm = true` in the executable options passed to
`b.addExecutable`. Rebuild before starting a new session.
