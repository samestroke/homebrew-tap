# Samestroke's Homebrew tap

```sh
brew install samestroke/tap/samestroke
```

`samestroke` generates PlantUML class diagrams from source code: see
[samestroke/cli](https://github.com/samestroke/cli).

The [Update workflow](.github/workflows/update.yml) commits the formula that the latest release
there carries. It runs every night, and by hand right after a release:
`gh workflow run update.yml -R samestroke/homebrew-tap`.
