# csound-ac-wasm

Michael Gogins<br>
https://github.com/gogins<br>
http://michaelgogins.tumblr.com

## Introduction

This repository builds and packages the WebAssembly build of
[CsoundAC](https://github.com/gogins/csound-ac), the Csound Algorithmic
Composition library. The staged runtime is `CsoundAC.js` and `CsoundAC.wasm`.

Csound itself is still compiled, because CsoundAC links it. This package does
not ship a browser Csound runtime. Pages that need Csound should use
[`@csound/browser`](https://github.com/csound/csound/tree/main/csound/browser).

The build uses Csound 7. CsoundAC in this package has the same facilities as
the C++ library, including music models, chord spaces, and score generation,
and somewhat less speed.

Please log bug reports or suggestions at
https://github.com/gogins/csound-ac-wasm/issues.

## Changes

See https://github.com/gogins/csound-ac-wasm/commits/main for the commit log.

## Installation

Download the latest `csound-ac-wasm-{version}.zip` from the
[release page](https://github.com/gogins/csound-ac-wasm/releases). Unzip it
and it is ready to use. Copy `CsoundAC.js` and `CsoundAC.wasm` next to the
page that loads them.

## Testing

To validate a build or installation, go to the `csound-ac-wasm/web` directory
and run:

```
python3 -m http.server
```

Then open `http://localhost:8000/trichord_space.html`. That page loads
`CsoundAC.js` and `CsoundAC.wasm`.

## Building

If you are going to use csound-ac-wasm, download the binary release. If you
are going to build it, follow these instructions.

Boost headers and Eigen must be available to the Emscripten toolchain. On
Debian or Ubuntu, install `libeigen3-dev` and `libboost-dev`. Only the header
files are used.

The main build scripts are:

1. `build-prerequisites-wasm.sh`, which installs or updates the Emscripten SDK.

2. `build-wasm.sh`, which updates submodules, builds libsndfile, Csound for
   WASM, and CsoundAC for WASM, and writes the release package. The staged
   runtime keeps `CsoundAC.js` and `CsoundAC.wasm`.

## Release Notes

### [v4.0.0-beta]

- Ported to Csound version 7.
- The package ships CsoundAC only. Browser pages that need Csound use
  `@csound/browser`.
- Many build scripts have been re-implemented in `CMakeLists.txt`.
- Changed directory layout.
