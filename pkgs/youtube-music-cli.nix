{ pkgs }:
let
  pname = "youtube-music-cli";
  version = "0.0.71";
in
pkgs.stdenvNoCC.mkDerivation {
  inherit pname version;

  src = pkgs.fetchurl {
    url = "https://registry.npmjs.org/@involvex/youtube-music-cli/-/youtube-music-cli-${version}.tgz";
    hash = "sha256-QpIMSNh2iMvVFFlt90P+bdAE0POhypaOp0AK6GVufqA=";
  };

  nativeBuildInputs = [ pkgs.makeWrapper ];

  unpackPhase = ''
    tar -xzf "$src"
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/bin" "$out/share/${pname}/dist/source" "$out/share/doc/${pname}"

    install -Dm644 package/dist/source/cli.js "$out/share/${pname}/dist/source/cli.js"

    makeWrapper "${pkgs.bun}/bin/bun" "$out/bin/${pname}" \
      --add-flags "$out/share/${pname}/dist/source/cli.js" \
      --prefix PATH : "${pkgs.lib.makeBinPath [ pkgs.mpv pkgs.yt-dlp ]}"

    ln -s "${pname}" "$out/bin/ymc"

    install -Dm644 package/readme.md "$out/share/doc/${pname}/README.md"
    install -Dm644 package/CHANGELOG.md "$out/share/doc/${pname}/CHANGELOG.md"
    install -Dm644 package/LICENSE "$out/share/doc/${pname}/LICENSE"

    runHook postInstall
  '';

  meta = with pkgs.lib; {
    description = "Terminal UI music player for YouTube Music";
    homepage = "https://github.com/involvex/youtube-music-cli";
    license = licenses.mit;
    mainProgram = pname;
    platforms = [ "x86_64-linux" "aarch64-linux" ];
  };
}
