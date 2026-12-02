# Chrono Escape: A Race Through Time

A helicopter-style browser game. Your time machine is leaking, and every second you fly, centuries race past.
Survive from the age of the dinosaurs to the drone swarms of the future.

## Play

Download `chrono-escape.html` and open it in any modern browser. No install or build step.

## Controls

- **Hold** Space / Up / W, or hold the mouse button or a finger on the screen, to thrust upward. Let go to drop.
- Dodge everything, and don't hit the ground or fly off the top of the screen.
- Grab the glowing ◆ time crystals for +50 points.
- A red ❗ on the edge of the screen means something fast is about to strike from that side.
- After a crash, press Space or click to try again. Your best score is saved in the browser.
- Press **M**, or click the speaker in the bottom-right corner, to mute or unmute the sound.

## The eras

Each era lasts about 20 seconds before the time machine warps you forward to the next one.

| Era | Years | Threats |
|---|---|---|
| 1. The Jurassic | 150 – 66 million BC | Pterodactyls |
| 2. The Age of Birds | 66 million – 12,000 BC | Giant eagles and flocks of birds |
| 3. Ancient Empires | 3000 BC – 1450 AD | Archers shooting arrows from the ground, crows |
| 4. The Age of Sail | 1500 – 1800 AD | Galleons firing cannonballs, hot-air balloons |
| 5. The World Wars | 1914 – 1945 AD | Artillery flak bursts (a red circle shows where), biplanes |
| 6. The Jet Age | 1950 – 2000 AD | Supersonic jets, helicopters, homing missiles |
| 7. The Drone Swarm | 2010 AD onward | Hovering drones that lock on and dash, snaking drone swarms |

The game keeps getting faster, and the last era goes on until you crash.

## Sound

All music and sound effects are generated live in the browser with the Web Audio API, so there are no audio files.
A calm theme plays between runs. A chase theme plays during a run: it speeds up as the game does, and it moves
up a key with new instruments in each era.

## Deploy to Kubernetes

The game is served at `https://chrono-escape.lab.pocs.plural.sh` from the `ekslab-prod` cluster, following the same
pattern as `pluralsh-demos/mjg-game` (DOOM):

| Path | Purpose |
|---|---|
| `Dockerfile` | Unprivileged nginx (port 8080, `/healthz`) serving `chrono-escape.html` as `index.html` |
| `docker/nginx.conf` | nginx site config |
| `.github/workflows/docker.yaml` | Builds the image and pushes it to `ghcr.io/pluralsh-demos/expert-train` (`latest` and `sha-<commit>`) |
| `k8s/` | Kustomize manifests: Namespace `expert-train`, Deployment, Service, Ingress |

Plural CD deploys `k8s/` from `main` via `bootstrap/apps/expert-train.yaml` in `pluralsh-demos/plrl-eksdemo-mgmt`.
The Ingress uses the `nginx` class, which Traefik serves on the ekslab clusters. TLS comes from cert-manager's
`dns01` ClusterIssuer (Let's Encrypt via Route53), and external-dns publishes the hostname. The Deployment pulls
`latest` with `imagePullPolicy: Always`, so after a push to `main`, restart the Deployment to pick up the new image,
or pin `newTag` in `k8s/kustomization.yaml` to a `sha-<commit>` tag.

To apply by hand instead: `kubectl apply -k k8s/`.
