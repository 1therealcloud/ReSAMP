{ pkgs, ... }:

{
  packages = with pkgs; [
    # the original compiler is a 32-bit Windows MSVC, so wine has to run 32-bit binaries, and the game needs graphics
    wineWow64Packages.stable

    # archive / file inspection
    unzip
    unar # compact.rar
    msitools # the Platform SDK is embedded in VS_SETUP.MSI
    _7zz
    file
    binutils

    # PE + PDB tooling (llvm-objdump, llvm-readobj, llvm-pdbutil...)
    llvmPackages.llvm

    # disassembly / decompilation
    ghidra
  ];

  # pefile for PE parsing, capstone for disassembly
  languages.python = {
    enable = true;
    package = pkgs.python3.withPackages (ps: with ps; [ pefile capstone ]);
  };

  # readelf output is localized otherwise, which breaks grepping
  env.LC_ALL = "C";
}
