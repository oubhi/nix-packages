final: prev: {
  yosys-slang = final.callPackage ./pkgs/yosys-slang.nix { };
  yosysWith = final.callPackage ./pkgs/yosys-with.nix { };
}
