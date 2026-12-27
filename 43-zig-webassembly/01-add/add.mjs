import { readFile } from "node:fs/promises";

const bytes = await readFile("add.wasm");
const { instance } = await WebAssembly.instantiate(bytes);

console.log(instance.exports.add(40, 2));
