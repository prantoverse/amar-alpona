# Alpona Spam · আল্পনা

A kaleidoscope drawing toy for making alpona together. **▶ Play:** https://prantoverse.github.io/amar-alpona/ · [Solo mode](https://prantoverse.github.io/amar-alpona/solo/)

Pick a shape and a color, then tap or drag. Every stamp gets mirrored around the center, so whatever you spam turns into an alpona.

- **Multiplayer** (`index.html`): open a room, send the link to two friends, and draw on one canvas in real time. You see each other's live cursors and strokes, and the room's history persists.
- **Solo** (`solo/`): the same toy offline, with no backend.

Both modes export a 1080×1920 story card you can share.

## Features

- 10 tools: petal, drop, dot, ring, leaf, diamond, moon, spiral, arch, freehand brush
- 6/8/12/16-fold mirror symmetry
- Palette plus rainbow mode, adjustable size, "Surprise" auto-fill
- Up to 3 players per room, each with their own undo
- Single-file HTML with no build step. Uses vanilla JS + Canvas 2D, and Supabase for multiplayer

## Run locally

```bash
npx serve .
# or: python3 -m http.server
```

Solo mode works from any static host. Multiplayer needs a Supabase project.

## Multiplayer setup

1. Create a Supabase project.
2. Run [`supabase/schema.sql`](supabase/schema.sql) in the SQL editor.
3. In `index.html`, set `SB_URL` and `SB_KEY` (the **publishable** key) to your project's values.

How it works: strokes go out over a Realtime broadcast channel (`alpona:<room>`) about 10 times a second for live drawing. Finished stamps and undos are also appended to the `events` table, so anyone who joins later replays the full alpona. Presence tracks who's in the room and caps it at 3.

## Deploy

Any static host works (GitHub Pages, Netlify, Cloudflare Pages). For GitHub Pages: Settings → Pages → deploy from the `main` branch, root folder.

## License

MIT. Made by [Pranto](https://github.com/prantoverse) / PatiHash Creative.
