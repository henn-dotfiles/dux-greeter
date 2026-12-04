# dms-greeter master (henn)

This is upstream [dux-greeter](https://github.com/duxlabs-dev/dux-greeter)
(dms-greeter) master with local patches. Each patch lives on its own
`henn/<name>` branch, and `henn/main` merges all of them on top of upstream
master.

| Branch | Patch |
|---|---|
| `henn/fade` | The greeter fades in at start and out again once authentication succeeds |

## henn/fade

The greeter appeared and disappeared in one frame, so both ends of a login
were hard cuts. `GreeterSurface` now fades `GreeterContent` in when the
surface maps, and fades it out when `GreeterState.unlocking` turns true on a
successful authentication.

greetd replaces the greeter as soon as the session launches, which would cut
the fade-out short, so `GreeterContent.memoryFlushDelayMs` grows from 120 ms
to 300 ms - just past the 220 ms fade.

The matching halves live in the DMS fork: `henn/session-fade-in` fades the
desktop in from black when the session's shell starts, and
`henn/lock-transition` does the same for the lock screen.

## Build

The binary embeds the QML UI and, with `QTBASE=1`, the `dux-qt-base`
runtime it dlopens:

```sh
git clone -b henn/main --recurse-submodules https://github.com/henn-dotfiles/dux-greeter.git
cd dux-greeter
CMAKE_BUILD_PARALLEL_LEVEL=8 GOTOOLCHAIN=auto make -C core build QTBASE=1
sudo install -Dm755 core/bin/dms-greeter /opt/henn/bin/dms-greeter
```

[henn-dotfiles/desktop](https://github.com/henn-dotfiles/desktop) does this
and links `/usr/local/bin/dms-greeter` to it.

