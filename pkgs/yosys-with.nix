{
  symlinkJoin,
  makeWrapper,
  yosys,
}:
plugins:
symlinkJoin {
  name = "yosys-with-plugins";
  paths = plugins ++ [ yosys ];
  nativeBuildInputs = [ makeWrapper ];
  postBuild = ''
    wrapProgram $out/bin/yosys \
      --set YOSYS_PATH $out/share/yosys \
      --set YOSYS_PLUGIN_PATH $out/share/yosys/plugins
  '';
  meta.mainProgram = "yosys";
}
