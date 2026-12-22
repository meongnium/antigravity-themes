import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const PLUGIN_ROOT = path.resolve(__dirname, "..");
const THEME_PATH = path.join(PLUGIN_ROOT, "themes", "midnight-yatai.json");
const SCENES = [
  "01-kyoto",
  "02-ginzan",
  "03-fuji",
  "04-shinjuku",
  "05-arashiyama",
  "06-hanabi",
  "07-kamakura",
  "08-miyajima",
];

if (!fs.existsSync(THEME_PATH)) {
  process.exit(1);
}

const raw = fs.readFileSync(THEME_PATH, "utf8");
const theme = JSON.parse(raw);

const currentHome = String(theme?.wallpapers?.home?.src || "");
const currentChat = String(theme?.wallpapers?.chat?.src || "");
const isEco = currentChat.endsWith("chat-static.webp");

const currentIdx = SCENES.findIndex((s) => currentHome.includes(s));
const nextScene = SCENES[(currentIdx + 1) % SCENES.length];

const chatName = isEco ? "chat-static.webp" : "chat.webp";
const homeFile = path.join(PLUGIN_ROOT, "assets", "scenes", nextScene, "home.webp");
const chatFile = path.join(PLUGIN_ROOT, "assets", "scenes", nextScene, chatName);

if (!fs.existsSync(homeFile) || !fs.existsSync(chatFile)) {
  process.exit(1);
}

theme.wallpapers.home.src = `assets/scenes/${nextScene}/home.webp`;
theme.wallpapers.chat.src = `assets/scenes/${nextScene}/${chatName}`;

// In-place UTF-8 (no BOM) write so watchers see only MODIFIED, never REMOVED.
fs.writeFileSync(THEME_PATH, JSON.stringify(theme, null, 2) + "\n", "utf8");
console.log(`Rotated Midnight Yatai -> ${nextScene} (${isEco ? "eco-static" : "living-5fps"})`);
