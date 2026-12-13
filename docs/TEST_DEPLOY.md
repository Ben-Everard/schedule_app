# Test deployment — Linode hub + AI on your Mac (via Tailscale)

A **testing-only** setup so you and others can use the app from anywhere. It is
NOT the production setup. When it's ready for Mom, everything collapses back
onto the in-house mini PC and stays local (see "Promote to in-house" at the end).

**Golden rule:** the test instance uses **fake seed data only**. No real
information about Mom ever touches Linode.

## The shape

```
   testers' phones ──► Linode (public, cheap, ~1–2 GB)        your Mac
                       • hub: Node + SQLite + API             • worker: Chatterbox TTS (app.py, .venv-cbx)
                       • audio cache                          • Ollama (event extraction)
                                 │                                     ▲
                                 └──────────── Tailscale ──────────────┘
                                   WORKER_URL + OLLAMA_URL → Mac's 100.x IP
                                   (private tailnet, never a public port)
```

The Linode runs only the light part. For audio or voice-parsing it calls back to
your Mac over Tailscale. The AI never leaves your machine; the worker/Ollama are
never exposed publicly. The only public surface is the Linode hub.

---

## Prerequisites
- [ ] A Tailscale account (free tier is fine). https://tailscale.com
- [ ] A Linode account + one small instance (Nanode 1 GB or 2 GB shared CPU).
- [ ] Your Mac with the worker (`.venv-cbx`) and Ollama already working locally.

---

## Part A — Your Mac (the AI side)

1. [ ] Install Tailscale on the Mac and sign in. Get its tailnet IP:
   ```bash
   tailscale ip -4          # e.g. 100.101.102.103  — call this MAC_TS_IP
   ```
2. [ ] Run the **worker** bound to the tailnet so only the tailnet reaches it
   (not 127.0.0.1, which the Linode couldn't reach; not 0.0.0.0 unless firewalled):
   ```bash
   cd worker
   .venv-cbx/bin/python -m uvicorn app:app --host 0.0.0.0 --port 8900
   # 0.0.0.0 + macOS firewall is simplest; to be strict, bind --host $MAC_TS_IP
   ```
   Keep the Chatterbox env you locked in: `VOICE_SAMPLE=voices/clip11.wav`,
   `TTS_EXAGGERATION=0.45`, `TTS_CFG_WEIGHT=0.50`.
3. [ ] Run **Ollama** reachable over the tailnet (default binds localhost only):
   ```bash
   OLLAMA_HOST=0.0.0.0:11434 ollama serve
   ollama pull gemma2:9b        # once, if not already pulled
   ```
4. [ ] Keep the Mac awake during test sessions:
   ```bash
   caffeinate -s               # leave this running in a terminal
   ```
5. [ ] (Optional, stricter) Instead of 0.0.0.0 + firewall, use Tailscale ACLs to
   allow only the Linode node to hit ports 8900 and 11434.

> If the Mac sleeps or drops offline: the app keeps working, but **new** audio and
> voice-parsing fail until it's back. Already-synthesized audio keeps serving from
> the hub's cache, so pre-warm a test day's clips while the Mac is up.

---

## Part B — The Linode (the hub side)

1. [ ] Create the instance (Ubuntu LTS). SSH in. Create a non-root user.
2. [ ] Install Node LTS + git:
   ```bash
   curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
   sudo apt-get install -y nodejs git
   ```
3. [ ] Install Tailscale and join the tailnet:
   ```bash
   curl -fsSL https://tailscale.com/install.sh | sh
   sudo tailscale up
   tailscale ping $MAC_TS_IP     # confirm the Mac is reachable
   ```
4. [ ] Clone the repo and build:
   ```bash
   git clone <your repo> schedule_app && cd schedule_app
   npm install
   npm run build -w core         # or however core builds; then run from dist
   ```
5. [ ] Create the hub env file (NOT committed — secrets stay off the repo).
   `core/.env` or exported in the service unit:
   ```ini
   HOST=0.0.0.0
   PORT=8080
   HOUSE_TZ=America/New_York
   DB_PATH=/home/<user>/schedule_app/data/test.db
   # AI delegated back to your Mac over Tailscale:
   WORKER_URL=http://100.101.102.103:8900       # MAC_TS_IP
   OLLAMA_URL=http://100.101.102.103:11434       # MAC_TS_IP
   OLLAMA_MODEL=gemma2:9b
   # Leave CALENDAR_ID unset for the test box unless you want calendar polling.
   ```
6. [ ] Run the hub as a service so it survives reboots/SSH drops (systemd unit,
   `Restart=always`, `EnvironmentFile=.../core/.env`, `ExecStart=node dist/main.js`).
7. [ ] Seed fake demo data (reuse the approach from `worker/seed_events.py` — POST
   confirmed, Mom-visible events to `/events`). Keep a `seed_test.py` with obviously
   fake names so no one confuses it with real data.
8. [ ] Smoke test on the box: `curl -s localhost:8080/health` →
   `curl -s localhost:8080/audio/today -o /tmp/t.wav && file /tmp/t.wav`
   (should report "Microsoft PCM, 16 bit" — confirms the Mac round-trip works).

---

## Access — how testers reach it (no API auth exists yet)

The hub currently has **no server-side auth**. Pick one:

**Option 1 — Tailscale-only (recommended, zero code change, nothing public).**
- [ ] Add each tester to your tailnet (Tailscale supports sharing a single node
      with specific people without giving them your whole network).
- [ ] App points at the Linode's tailnet IP. Nothing is exposed to the internet.
- Trade-off: testers must install Tailscale (friction for casual testers).

**Option 2 — Public URL + a shared credential.**
- [ ] Put **Caddy** in front of the hub for automatic HTTPS + basic auth:
   ```
   test.yourdomain.com {
       basic_auth { tester <bcrypt-hash> }
       reverse_proxy localhost:8080
   }
   ```
- [ ] Needs a domain pointed at the Linode IP.
- ⚠️ Requires a small hub change: the app's dio client must send the credential
      on every request (a `dio` interceptor adding the `Authorization` header).
      Without the proxy, a bare public `:8080` is **wide open** — anyone can
      read/write events. Don't skip this.

---

## Part C — The app

Build pointing at the test hub (replace with your Tailscale IP or Caddy domain):
```bash
cd app
flutter run --dart-define=HUB_BASE_URL=https://test.yourdomain.com
# or Tailscale:   --dart-define=HUB_BASE_URL=http://100.x.y.z:8080
```
For distributing to testers, build a release APK with the same `--dart-define`
and share the APK (or Firebase App Distribution / Play internal testing).

---

## Security checklist (test box)
- [ ] Fake data only; never Mom's real data.
- [ ] Worker + Ollama reachable **only** over Tailscale, never a public port.
- [ ] Linode hub gated (Tailscale-only, or Caddy auth). Never bare public `:8080`.
- [ ] No secrets committed — `.env` lives on the box only.
- [ ] `ufw` on the Linode: allow 22 + 443 (Caddy) or just the tailnet; block 8080 publicly.

---

## Promote to in-house (when it's ready for Mom)
- Stand up the mini PC in the house; run hub **and** worker + Ollama on it (all local).
- `WORKER_URL`/`OLLAMA_URL` become `localhost` again — the Tailscale hop disappears.
- Remote access for you (Ben) is Tailscale-only; no public exposure, per CLAUDE.md.
- Decommission the Linode box; it never held real data.
