# Games

Released builds of the studio's games: downloads for macOS and Windows on the
[Releases](../../releases) page, and the web versions at
**https://janzka.github.io/games-releases/**.

Each game has its own release tag, `<game>-v<version>`, and a `site/<game>/latest.json`
that the games read to offer an update. Nothing here is edited by hand: the private repo's
`tools/release` makes the releases and commits the manifests, and the Pages workflow puts
each game's newest web build on the site.

## Opening a download

The games aren't notarised, so the system asks once:

- **macOS:** open the app once, then System Settings > Privacy & Security > Open Anyway.
- **Windows:** SmartScreen > More info > Run anyway.

After that the game offers its own updates from its menu, and asks before downloading.
