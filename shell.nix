{ pkgs ? import <nixpkgs> {} }:

let
  litex = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/litex.nix {
      buildPythonPackage = buildPythonPackage;
      packaging = packaging;
      requests = requests;
      pyserial = pyserial;
      migen = migen;
    };

  litex_boards = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/litex_boards.nix {
      buildPythonPackage = buildPythonPackage;
      litex = litex;
      migen = migen;
    };

  litex_spi = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/litex_spi.nix {
      buildPythonPackage = buildPythonPackage;
      litex = litex;
      migen = migen;
    };

  litex_eth = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/litex_eth.nix {
      buildPythonPackage = buildPythonPackage;
      litex = litex;
      migen = migen;
    };

  litex_scope = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/litex_scope.nix {
      buildPythonPackage = buildPythonPackage;
      litex = litex;
      migen = migen;
    };

  litex_iclink = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/litex_iclink.nix {
      buildPythonPackage = buildPythonPackage;
      litex = litex;
      migen = migen;
    };

  litex_sdcard = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/litex_sdcard.nix {
      buildPythonPackage = buildPythonPackage;
      litex = litex;
      migen = migen;
    };

  litex_dram = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/litex_dram.nix {
      buildPythonPackage = buildPythonPackage;
      litex = litex;
      migen = migen;
    };

  compiler_rt = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/compiler_rt.nix {
      buildPythonPackage = buildPythonPackage;
    };

  picolibc = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/picolibc.nix {
      buildPythonPackage = buildPythonPackage;
    };

  vexriscv = with pkgs; with python3Packages;
    pkgs.callPackage ./nix/vexriscv.nix {
      buildPythonPackage = buildPythonPackage;
    };
in

pkgs.mkShell {
  buildInputs = with pkgs; with python3Packages; [
    pkgs.python313
    pkgs.python313Packages.migen
    pkgs.python313Packages.pyaml
    litex
    #litex_boards
    litex_sdcard
    #litex_scope
    litex_spi
    litex_eth
    litex_dram
    litex_iclink
    compiler_rt
    picolibc
    vexriscv

    bluespec
    openfpgaloader
  ];


  shellHook = ''
    export BLUESPECDIR=${pkgs.bluespec}/lib
    '';
}
