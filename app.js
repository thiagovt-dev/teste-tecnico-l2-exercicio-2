const mysql = require("mysql2/promise");

const DAY = Number(process.env.DAY || 1);
const OPEN = process.env.OPEN || "08:00";
const CLOSE = process.env.CLOSE || "18:00";

function toMinutes(t) {
  const [H, M] = t.split(":").map(Number);
  return H * 60 + M;
}
function toHHMM(m) {
  return String(Math.floor(m / 60)).padStart(2, "0") + ":" + String(m % 60).padStart(2, "0");
}

(async () => {
  const conn = await mysql.createConnection({
    host: "127.0.0.1",
    user: "app",
    password: "app",
    database: "school",
  });

  const [rows] = await conn.execute(
    `
    SELECT r.id AS room_id, r.name AS room,
           DATE_FORMAT(cs.start_time, '%H:%i') AS start,
           DATE_FORMAT(cs.end_time,   '%H:%i') AS end
    FROM room r
    LEFT JOIN class_schedule cs ON cs.room_id = r.id AND cs.day_of_week = ?
    ORDER BY r.name, cs.start_time
  `,
    [DAY]
  );

  const map = new Map();
  for (const r of rows) {
    if (!map.has(r.room_id)) map.set(r.room_id, { roomId: r.room_id, room: r.room, occupied: [] });
    if (r.start && r.end) map.get(r.room_id).occupied.push({ start: r.start, end: r.end });
  }

  const openM = toMinutes(OPEN),
    closeM = toMinutes(CLOSE);
  const out = [];

  for (const { roomId, room, occupied } of map.values()) {
    occupied.sort((a, b) => a.start.localeCompare(b.start));
    const merged = [];
    for (const it of occupied) {
      const s = toMinutes(it.start),
        e = toMinutes(it.end);
      if (!merged.length || s > merged[merged.length - 1].end) merged.push({ start: s, end: e });
      else merged[merged.length - 1].end = Math.max(merged[merged.length - 1].end, e);
    }

    const free = [];
    if (merged.length === 0) {
      if (openM < closeM) free.push({ start: OPEN, end: CLOSE });
    } else {
      if (openM < merged[0].start)
        free.push({ start: toHHMM(openM), end: toHHMM(merged[0].start) });
      for (let i = 0; i < merged.length - 1; i++) {
        if (merged[i].end < merged[i + 1].start)
          free.push({ start: toHHMM(merged[i].end), end: toHHMM(merged[i + 1].start) });
      }
      if (merged[merged.length - 1].end < closeM)
        free.push({ start: toHHMM(merged[merged.length - 1].end), end: toHHMM(closeM) });
    }

    out.push({ roomId, room, dayOfWeek: DAY, occupied, free });
  }

  const fs = require("fs");
  const path = require("path");
  const reportsDir = path.join(__dirname, "reports");
  if (!fs.existsSync(reportsDir)) fs.mkdirSync(reportsDir);
  fs.writeFileSync(path.join(reportsDir, "rooms.json"), JSON.stringify(out, null, 2));
  console.log("Relatório salvo em reports/rooms.json");
  await conn.end();
})().catch((err) => {
  console.error(err);
  process.exit(1);
});
