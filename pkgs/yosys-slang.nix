{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  yosys,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "yosys-slang";
  version = "0-unstable-2026-06-11";

  src = fetchFromGitHub {
    owner = "povik";
    repo = "yosys-slang";
    rev = "3251530961e0e8a8054098c9bb8376474958944a";
    hash = "sha256-e3DPddB5dQeA7EvUxO5wl7GwhI6bSoAulADl2MDIk70=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];
  buildInputs = [ yosys ];

  cmakeFlags = [
    "-DYOSYS_CONFIG=${yosys}/bin/yosys-config"
    "-DCMAKE_BUILD_TYPE=Release"
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 "$(find . -name slang.so -type f -print -quit)" \
      "$out/share/yosys/plugins/slang.so"
    runHook postInstall
  '';

  passthru.plugin = "slang";

  meta = {
    description = "slang-based SystemVerilog frontend for Yosys (read_slang)";
    homepage = "https://github.com/povik/yosys-slang";
    license = lib.licenses.isc;
    platforms = lib.platforms.all;
  };
})
