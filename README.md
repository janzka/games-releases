# Games

Released builds of the studio's games: downloads for macOS and Windows on the
[Releases](../../releases) page, and the web versions at
**https://games.1byte.fi/**.

Each game has its own release tag, `<game>-v<version>`, and a `site/<game>/latest.json`
that the games read to offer an update. Nothing here is edited by hand: the private repo's
`tools/release` makes the releases and commits the manifests.

## The site

games.1byte.fi runs on Dokploy from the private studio repo. It fetches `site/` from this
repo every two minutes and unpacks each game's newest web build from its release, so a
release is on the site within a few minutes. `site/` is that data: keep it here.

## Opening a download

The games aren't notarised, so the system asks once:

- **macOS:** open the app once, then System Settings > Privacy & Security > Open Anyway.
- **Windows:** SmartScreen > More info > Run anyway.

After that the game offers its own updates from its menu, and asks before downloading.
