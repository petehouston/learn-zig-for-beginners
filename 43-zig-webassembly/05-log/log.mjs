import { readFile } from "node:fs/promises";

let zig;
const page = {
    consoleLog: (pointer, len) =>
        console.log(new TextDecoder().decode(new Uint8Array(zig.memory.buffer, pointer, len))),
};
const { instance } = await WebAssembly.instantiate(await readFile("log.wasm"), { page });
zig = instance.exports;

console.log(zig.third(2));
try {
    zig.third(5);
} catch (error) {
    console.log(error.name);
}
