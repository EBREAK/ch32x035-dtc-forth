{
  description = "wch mcu development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/7a6522c868711d06e3a520bbcdfafe9806f4337f";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      devShells = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          # Bare-metal RISC-V toolchain, prefix `riscv64-none-elf-`, which is
          # the makefile's default CROSS_COMPILE.
          riscv = pkgs.pkgsCross.riscv64-embedded.buildPackages;
          wlinkSrc = pkgs.fetchFromGitHub {
            owner = "ch32-rs";
            repo = "wlink";
            rev = "c77c4a92111e5a0ba5b1742707d36935896ac636";
            hash = "sha256-wzueFY/mymQokp0ebBvTEXkhAIF/o3jXUZCctLjCz3E=";
          };
          wchispSrc = pkgs.fetchFromGitHub {
            owner = "ch32-rs";
            repo = "wchisp";
            rev = "f51b1ce729d1b3e85e3756ce41c1fb29f1a39dd8";
            hash = "sha256-I9ENwExUbjFYS0CXu8qjLj8zPjsu35OQazC4K2Hv59Y=";
          };
          # buildRustPackage consumes cargoHash at call time, so overrideAttrs
          # must replace cargoDeps instead.
          # Nightly builds: wlink supports the CH32V407/CH32V467 (CH32V4X7)
          # family; upstream wchisp does not support it yet.
          wlink = pkgs.wlink.overrideAttrs (_: rec {
            version = "0.1.3-unstable-2026-11-12";
            src = wlinkSrc;
            cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
              name = "wlink-${version}";
              src = wlinkSrc;
              hash = "sha256-+42hOf3lemXrGpxhgfBBD1ymVePfuJB9BmAYPcoTreQ=";
            };
            doInstallCheck = false;
          });
          wchisp = pkgs.wchisp.overrideAttrs (_: rec {
            version = "0.3.0-unstable-2026-11-15";
            src = wchispSrc;
            cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
              name = "wchisp-${version}";
              src = wchispSrc;
              hash = "sha256-8EujHNXzvRf1lEdhRMlYuEr10+7yTb/MOTM0C9IgPg0=";
            };
            doInstallCheck = false;
          });
          openocdSrc = pkgs.fetchFromGitHub {
            owner = "EBREAK";
            repo = "openocd";
            rev = "e185741c2acd81b7fbaa542982c4a4126d7c42c7";
            hash = "sha256-EY9kmr7LfZbTfkLJttt3yna9q1lICRrjzKVAxUwourw=";
          };
          # EBREAK's wch-k3 branch adds the WCH-Link (wlinke) adapter and
          # wch_riscv flash driver used by `make ocd`.
          openocd-wch-k3 = pkgs.openocd.overrideAttrs (old: rec {
            pname = "openocd-wch-k3";
            version = "0.12.0-unstable-2026-09-06";
            src = openocdSrc;
            nativeBuildInputs = old.nativeBuildInputs ++ [
              pkgs.autoconf
              pkgs.automake
              pkgs.libtool
              pkgs.which
            ];
            preConfigure = "bash ./bootstrap";
          });
        in {
          default = pkgs.mkShell {
            # EBREAK's wch-k3 fork adds the wlink interface used by `make ocd`.
            packages = [
              riscv.gcc
              riscv.binutils
              riscv.gdb
              pkgs.gnumake
              # Flashing (make flash) and ISP mode.
              wlink
              wchisp
              # Debug server
              openocd-wch-k3
              # USB CDC console.
              pkgs.picocom
              pkgs.minicom # ascii-xfr, used by picocom --send-cmd
              # code editor
              pkgs.nvi
            ];
            # The cross cc-wrapper inherits host hardening flags
            # (-z relro/-z now), which the bare-metal linker ignores.
            NIX_HARDENING_ENABLE = "";
          };
        });
    };
}
