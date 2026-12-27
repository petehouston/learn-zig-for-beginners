import { readFile } from "node:fs/promises";

const { instance } = await WebAssembly.instantiate(await readFile("text.wasm"));
const zig = instance.exports;

function capitalize(text) {
    const bytes = new TextEncoder().encode(text);
    const pointer = zig.alloc(bytes.length);
    if (pointer === 0) throw new Error("out of memory");
    try {
        new Uint8Array(zig.memory.buffer, pointer, bytes.length).set(bytes);
        zig.capitalize(pointer, bytes.length);
        return new TextDecoder().decode(new Uint8Array(zig.memory.buffer, pointer, bytes.length));
    } finally {
        zig.free(pointer, bytes.length);
    }
}

console.log(capitalize("a walk along the river"));
