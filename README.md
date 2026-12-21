# tejasmate/tap

Unofficial Homebrew tap for [Freebuff](https://freebuff.com/).

## Privacy and ad-support notice

Freebuff is an ad-supported tool. According to the vendor's documentation, some models and features collect limited data for advertising, AI training, and sharing or selling with third parties, and prompts, agent traces, and interaction data may be analyzed to personalize ads. Review Freebuff's privacy policy and per-model data-use notices before using it with sensitive code or repositories.

## Packages

### Freebuff CLI (`freebuff`)

```sh
brew install tejasmate/tap/freebuff
```

- Installs the vendor's prebuilt release tarballs (`freebuff-darwin-arm64`, `freebuff-darwin-x64`, `freebuff-linux-arm64`, `freebuff-linux-x64`) from `CodebuffAI/codebuff-community`.
- Unlike the npm launcher package, the compiled binary does **not** self-update. Update by bumping the formula and running `brew upgrade tejasmate/tap/freebuff`.
- Intel Macs without AVX2 support may require the vendor's `darwin-x64-baseline` build, which this formula does not currently select.
- Only the Apple Silicon macOS build (`darwin-arm64`) has been tested locally; Intel and Linux builds are unverified.

### Freebuff Desktop (`freebuff-desktop`)

```sh
brew install --cask tejasmate/tap/freebuff-desktop
```

- Apple Silicon (`arm64`) only; requires macOS 13 (Ventura) or later.
- Includes a built-in updater (`electron-updater` / `Squirrel.framework` pointing at `https://freebuff.com/api/desktop/updates/mac-arm64/`), so `auto_updates true` is set.
- Because the formula and cask would otherwise collide on the same name, the CLI is named `freebuff` and the desktop app is named `freebuff-desktop`.

## Documentation

`brew help`, `man brew`, or check [Homebrew's documentation](https://docs.brew.sh).
