# youtube-music-cli-flake

A standalone flake packaging [`involvex/youtube-music-cli`](https://github.com/involvex/youtube-music-cli).

## Usage

Run it directly:

```sh
nix run github:wolfar/youtube-music-cli-flake
```

Build it locally:

```sh
nix build .#youtube-music-cli
./result/bin/youtube-music-cli
```

Install it into your profile:

```sh
nix profile install .#youtube-music-cli
```

Use it from another flake:

```nix
{
  inputs.youtube-music-cli.url = "github:wolfar/youtube-music-cli-flake";

  outputs = { self, nixpkgs, youtube-music-cli, ... }: {
    homeConfigurations."user@host" = ... {
      home.packages = [
        youtube-music-cli.packages.x86_64-linux.youtube-music-cli
      ];
    };
  };
}
```

## Notes

- Runtime state is stored by upstream under `~/.youtube-music-cli`.
- The packaged CLI is the upstream bundled `dist/source/cli.js` wrapped with Bun.
- `mpv` and `yt-dlp` are included on `PATH` by the wrapper.
