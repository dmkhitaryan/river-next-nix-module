{
  lib,
  stdenv,
  fetchFromCodeberg,
  wayland,
  pkg-config,
  wayland-scanner,
  libxkbcommon,
  vali,
  meson,
  ninja,
  wayland-protocols,
  tomlplusplus,
  libevdev,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "weave";
  version = "unstable-2026-11-29";

  src = fetchFromCodeberg {
    owner = "natthias";
    repo = "weave";
    rev = "3e1c6ac1b0b55fe3374f6ba898d7909b483da4df";
    hash = "sha256-KVPkG/zVBYBQB9KYW//enA37ZAnJDUiRv9pGkw4ckIA=";
  };

  nativeBuildInputs = [
    meson
    wayland-scanner
    pkg-config
    ninja
  ];

  buildInputs = [
    wayland
    libxkbcommon
    wayland-protocols
    tomlplusplus
    vali
    libevdev
  ];

  postPatch = ''
    find src -name '*.hh' -exec sed -i '1i#include <cstdint>' {} +
      
    sed -i '1i#include <memory>' src/weavectl/main.cc
    sed -i '1i#include <array>' src/weave/Weave.hh
    sed -i '1i#include <array>' src/weave/Output.hh
    sed -i '1i#include <limits>' src/weave/Output.hh
    sed -i '1i#include <optional>' src/weave/WindowRule.hh
    sed -i '1i#include <utility>' src/weave/WindowRule.hh
    sed -i '1i#include <optional>' src/weave/Window.hh
    sed -i '1i#include <optional>' src/common/include/util.hh
      
    substituteInPlace src/weave/Weave.hh \
      --replace-fail \
      'static const varlink_handler varlink_handler;' \
      'static const struct varlink_handler varlink_handler;'
  '';

  meta = {
    homepage = "https://codeberg.org/natthias/weave";
    description = "Dynamic tiling window manager configured through TOML.";
    license = with lib.licenses; [
      bsd3
      mit
    ];
    maintainers = with lib.maintainers; [
      dmkhitaryan
    ];
    platforms = lib.platforms.linux;
  };
})
