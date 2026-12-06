# lazycut.nix
{
  lib,
  buildGo126Module,
  fetchFromGitHub,
  makeWrapper,
  ffmpeg,
  chafa,
}:

buildGo126Module rec {
  pname = "lazycut";
  version = "0.5.0";

  src = fetchFromGitHub {
    owner = "ozemin";
    repo = "lazycut";
    rev = "v${version}";
    hash = "sha256-rCoXjlb3N9oPvkrMp+bUZJkGMo7btgh9VyOnZuamCfA=";
  };

  vendorHash = "sha256-/N9E4nit3FE7R+ZGxmURCY8HWgcxuBu7mvRmGtWHdZI=";

  nativeBuildInputs = [ makeWrapper ];

  ldflags = [
    "-s"
    "-w"
  ];

  postInstall = ''
    wrapProgram $out/bin/lazycut \
      --prefix PATH : ${
        lib.makeBinPath [
          ffmpeg
          chafa
        ]
      }
  '';

  meta = {
    description = "Terminal-based video trimming tool with in/out points and aspect ratio control";
    homepage = "https://github.com/ozemin/lazycut";
    license = lib.licenses.mit;
    mainProgram = "lazycut";
    platforms = lib.platforms.unix;
  };
}
