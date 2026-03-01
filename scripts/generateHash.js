const fs = require("fs");
const crypto = require("crypto");

const fileBuffer = fs.readFileSync("./ALU_logo.png");
const hashSum = crypto.createHash("sha256");
hashSum.update(fileBuffer);
const hex = hashSum.digest("hex");
console.log("SHA-256 Hash:", hex);
