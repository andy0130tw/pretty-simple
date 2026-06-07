#!/bin/bash -ex

wasm32-wasi-cabal build package:pretty-simple --enable-tests --enable-benchmarks --write-ghc-environment-files=always --flags="buildexample"
cp $(wasm32-wasi-cabal list-bin pretty-simple-reactor) reactor.wasm
~/.ghc-wasm/wasm32-wasi-ghc/lib/post-link.mjs -i reactor.wasm -o jsffi.js
