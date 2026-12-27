import { readFile } from "node:fs/promises";

const imports = {
    page: {
        show: (value) => console.log("Zig says", value),
    },
};
const { instance } = await WebAssembly.instantiate(await readFile("countdown.wasm"), imports);
instance.exports.countdown(3);
