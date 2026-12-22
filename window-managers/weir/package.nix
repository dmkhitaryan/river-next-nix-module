{
  lib,
  buildGoModule,
  fetchFromGitHub,
  makeWrapper,
  pkg-config,
  wayland-scanner,
  wayland,
  libxkbcommon,
}:

buildGoModule (finalAttrs: {
  pname = "weir";
  version = "unstable-2026-12-20";
  subPackages = [
    "cmd/weir"
    "cmd/weirctl"
    "cmd/wmsim"
  ];

  src = fetchFromGitHub {
    owner = "psanford";
    repo = "weir";
    rev = "758b2064091077f6b56f5cba68cd9a9c214b7c5f";
    hash = "sha256-a6zFbAl86dvScJJI2FUEaMfVbRB5Znr2OIaMnOZSa+0=";
  };

  vendorHash = null;

  nativeBuildInputs = [
    makeWrapper
    pkg-config
    wayland-scanner
  ];

  buildInputs = [
    wayland
    libxkbcommon
  ];

  postInstall = ''
    install -Dm755 example/init $out/example/init
    makeWrapper $out/example/init $out/bin/weir-init \
      --prefix PATH : $out/bin
  '';

  meta = {
    homepage = "https://github.com/psanford/weir";
    description = "Tiling window manager inspired by XMonad and Rivercarro, dynamic CLI configuration";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      dmkhitaryan
    ];
    platforms = lib.platforms.linux;
  };
})
