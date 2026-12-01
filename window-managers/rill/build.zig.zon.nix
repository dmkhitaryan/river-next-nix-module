# Hand-generated: zon2nix fails on lzj15/libffi's moving main branch.
{ lib, fetchgit, fetchurl, fetchzip, runCommand, zig_0_17, zstd,
  name ? "zig-packages", linkFarm ? null }:
let
  fetchZigGit = args: fetchgit (args // {
    fetchSubmodules = false;
    preFetch = ''
      export GIT_ATTR_SOURCE=4b825dc642cb6eb9a060e54bf8d69288fbee4904
      export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=core.autocrlf GIT_CONFIG_VALUE_0=false
    '';
  });
  # lzj15/libffi was force-pushed; the content the wayland fork pinned is gone.
  # Today's main is unpacked and filed under the hash the fork asks for.
  libffi = fetchzip {
    name = "libffi";
    url = "https://github.com/lzj15/libffi/archive/8921f058d9b53cd497b2876c3e4a136bbe0e48c1.tar.gz";
    hash = "sha256-tL42+qqGdffZa4hzxZJavf404eA7HbClJRXO/oUSP2M=";
  };
  libffiHave = "libffi-3.5.2-QhHaJ804AAAVjUNHT62nquuX4dNd24JMkQ873RuuB28b";
  libffiWant = "libffi-3.5.2-QhHaJ804AACtj-22zbBiwJ3Cik1rSv5Tc3yrd2lrA4dB";

  packages = {
    # ── rill ──
    "wayland-0.7.0-lQa1kuP8AQD5dW7_o-VKLVD_QbqXe7Zob78r2su7Pyex" = fetchzip {
      name = "wayland_scanner";
      url = "https://codeberg.org/ifreund/zig-wayland/archive/v0.7.0.tar.gz";
      hash = "sha256-9rsYFmaWySpCWuNLYuSmgrMFT+QXbdJAY2uEKW48+I8=";
    };
    "translate_c-2.0.2-Q_BUWvBNBwBgPKQJPblip6M7AHNK_IPNPmyv4rSIQMQc" = fetchzip {
      name = "translate_c";
      url = "https://codeberg.org/ziglang/translate-c/archive/2.0.2.tar.gz";
      hash = "sha256-Rg+ivGHlmTjTlLrfKrbqjEF0xalcIItUfeUaLH/UgTM=";
    };
    "aro-0.0.0-JSD1QvCRNwC2O1Jkop9TO6sXb1U1vhrH8FnYK1VdEMKn" = fetchZigGit {
      name = "aro";
      url = "https://codeberg.org/ziglang/arocc";
      rev = "630d99ed60fe61ccabe721f1af60881f8b2adde3";
      hash = "sha256-lG+T8svTkI3pHJrgTNccZS5sU2pMOMTs2gZ8qbTH5dQ=";
    };
    "N-V-__8AAGh7bAAD9LH6Hh6HB6br9SDZmRBbRu-_1NNpQ4GL" = fetchzip {
      name = "xkbcommon";
      url = "https://github.com/xkbcommon/libxkbcommon/archive/refs/tags/xkbcommon-1.13.2.tar.gz";
      hash = "sha256-JdS4+HPHDUUOUq5TUX2F5DicHif8wD3cPvMocWhD4S4=";
    };
    "N-V-__8AAOM9EQA8SyN285exZO9Ib8FLAhn4cDW7q55sCWMl" = fetchzip {
      name = "wayland_protocols";
      url = "https://gitlab.freedesktop.org/wayland/wayland-protocols/-/archive/1.50/wayland-protocols-1.50.tar.gz";
      hash = "sha256-LukbpVpSbwLQ6L6thqSULBn/z4Z6wf8I45/y8/+LU9E=";
    };
    "wayland-1.26.0-dxEBa2CKAAAsdTBunI7LsgWoUz87eXRfkfRSSmqIMwqu" = fetchzip {
      name = "wayland";
      url = "https://github.com/lzj15/wayland/archive/237c139c5d1ac9edbfe5fb6f60647c4c835d1dd6.tar.gz";
      hash = "sha256-f5wIPFJblREUARJSoaRFlE/gr24oEMwpbxHW380vMDM=";
    };

    # ── lzj15/wayland ──
    "N-V-__8AAA46JQABKU7sa-6xGUAN44uFsYSUS_w79UVuu7qo" = fetchZigGit {
      name = "wayland_upstream";
      url = "https://gitlab.freedesktop.org/wayland/wayland.git";
      rev = "87cc8a8728a923fc57938faa81ba0e74f34ecdc7";
      hash = "sha256-dnaXYcVfc4DfNRsAEL316eSTen9tpf+nuQbActege4E=";
    };
    "libexpat-2.7.1-3-y_akI147AACVHv6Ee16TCu2hqcVyJA2w2TtjVJR7n21k" = fetchZigGit {
      name = "libexpat";
      url = "https://github.com/allyourcodebase/libexpat.git";
      rev = "892b8b923bb1cf2983fe2f72fb4648c74a9918cd";
      hash = "sha256-CFq8pao2FW2Fyhy69vsHLzXEQw/ui4YabpqiL991l5w=";
    };
    "libxml2-2.15.3-qHdjhsNYAAAiL37il-_rW8h72n0EDUeJAZaAV0VV6wQa" = fetchZigGit {
      name = "libxml2";
      url = "https://github.com/allyourcodebase/libxml2.git";
      rev = "0edd5ae7ebb4a638cccbfc5e74097a5ce66982b7";
      hash = "sha256-AMnGI8hMAdjOrn9qfqUpqoMTkl89QKYpDSXavRaPTP4=";
    };
    "N-V-__8AAJHtBwDe4gR5ofaikfFsHj0vPE-uTQSAkqY2uRv_" = fetchZigGit {
      name = "epoll-shim";
      url = "https://github.com/jiixyj/epoll-shim.git";
      rev = "18159584bb3d17e601b9315a7398ace018251bdc";
      hash = "sha256-9rlhRGFT8LD98fhHbcEhj3mAIyqeQGcxQdyP7u55lck=";
    };

    # ── upstream sources of libexpat, libffi, libxml2 ──
    "N-V-__8AAMX2GwiF4I3vxSUHX70z0UP4G2EwLiT2Q9eNGkwN" = fetchZigGit {
      name = "libexpat_src";
      url = "https://github.com/libexpat/libexpat";
      rev = "f9a3eeb3e09fbea04b1c451ffc422ab2f1e45744";
      hash = "sha256-fAJgHW3KIe5qtQ0ymRiyB8WBt05bMz8b3+JBibCpzQw=";
    };
    "N-V-__8AAFDiVQA3Q01T64sEaf0mSRyePtaGEqV9gZ37pSti" = fetchzip {
      name = "libffi_src";
      url = "https://github.com/libffi/libffi/releases/download/v3.5.2/libffi-3.5.2.tar.gz";
      hash = "sha256-FJnD6zD6Jd9Tnxkca+mNzY+zRl7YLzJ5dRhny0l54NY=";
    };
    "N-V-__8AAGkIggL0prR3gvyXGozgwaS9Gmq1QoJmCjqqwEnB" = fetchzip {
      name = "libxml2_src";
      url = "https://download.gnome.org/sources/libxml2/2.15/libxml2-2.15.3.tar.xz";
      hash = "sha256-4oKDTks7XNC0y6RV3GU+JZScrvkbKCh/pActbVggBwg=";
    };
  };
  pathDependencyPackages = [ ];
in
runCommand name
  {
    nativeBuildInputs = [ zig_0_17 ];
    passthru = { inherit pathDependencyPackages; };
  }
  ''
    mkdir "$out"
    export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/cache"
    mkdir -p "$ZIG_GLOBAL_CACHE_DIR"
    zig fetch --help >/dev/null

    unpack() {
      local work="$TMPDIR/work/$1"
      mkdir -p "$work"
      local hash
      if ! hash="$(cd "$work" && zig fetch "$2" 2>"$work/log")"; then
        cat "$work/log" >&2
        return 1
      fi
      if [ "$hash" != "$1" ]; then
        echo "$2 is $hash to Zig, not $1" >&2
        return 1
      fi
      tar -xzf "$ZIG_GLOBAL_CACHE_DIR/p/$1.tar.gz" -C "$out"
      rm -f "$ZIG_GLOBAL_CACHE_DIR/p/$1.tar.gz"
      rm -rf "$work"
    }
    export -f unpack

    cores="''${NIX_BUILD_CORES:-0}"
    if [ "$cores" -le 0 ]; then cores="$(nproc)"; fi
    xargs -r -P "$cores" -n 2 bash -c 'unpack "$@"' unpack <<'LIST'
    ${lib.concatStrings (lib.mapAttrsToList (hash: src: "${hash} ${src}\n") packages)}
    LIST

    unpack ${libffiHave} ${libffi}
    mv "$out/${libffiHave}" "$out/${libffiWant}"
  ''
