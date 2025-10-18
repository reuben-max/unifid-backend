const { execSync } = require("child_process");
const fs = require("fs");

const envFile = ".env";
const content = fs.readFileSync(envFile, "utf8");

content.split("\n").forEach((line) => {
  if (!line || line.startsWith("#")) return;
  const [key, ...valueParts] = line.split("=");
  const keyName = key.trim();
  const value = valueParts.join("=").trim();
  if (keyName && value) {
    console.log(`Adding ${keyName}...`);
    execSync(`echo ${value} | vercel env add ${keyName} production`, { stdio: "inherit", shell: true });
  }
});
