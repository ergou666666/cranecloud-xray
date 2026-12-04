# cranecloud-xray

Xray VLESS + WS for Crane Cloud.

- Listen: 8080
- WS path: /tk-rail
- UUID: passed via env var `UUID` at deploy time, never baked into the image
- Image: `ghcr.io/ergou666666/cranecloud-xray:latest`

Deploy on Crane Cloud: Create Application > Docker image, image `ghcr.io/ergou666666/cranecloud-xray:latest`, port 8080, env var `UUID=<your-uuid>`.
