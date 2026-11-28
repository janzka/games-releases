# Games

Released builds of the studio's games: downloads for macOS and Windows on the
[Releases](../../releases) page, and the web versions at
**https://games.1byte.fi/**.

Each game has its own release tag, `<game>-v<version>`, and a `site/<game>/latest.json`
that the games read to offer an update. Nothing here is edited by hand: the private repo's
`tools/release` makes the releases and commits the manifests.

## The site

`hosting/` runs games.1byte.fi on Dokploy: nginx serves the site, and a sync container
fetches `site/` from this repo every two minutes and unpacks each game's newest web build
from its release. A release is on the site within a few minutes, and nothing is deployed by
hand. GitHub Pages isn't used for it, because Pages caps a site at 1 GB and the web builds
are bigger than that together.

In Dokploy, the site is a Compose service from this repo with `./hosting/docker-compose.yml` as
its path, and the domain games.1byte.fi on the service `web`, port 80, with HTTPS.

## Opening a download

The games aren't notarised, so the system asks once:

- **macOS:** open the app once, then System Settings > Privacy & Security > Open Anyway.
- **Windows:** SmartScreen > More info > Run anyway.

After that the game offers its own updates from its menu, and asks before downloading.
