{
  pkgs,
  nixgl,
  isNixOS,
  ...
}:

let
  t3codePackage =
    if isNixOS then
      pkgs.t3code
    else
      pkgs.symlinkJoin {
        name = "t3code-nixgl";

        paths = [ pkgs.t3code ];

        nativeBuildInputs = [ pkgs.makeWrapper ];

        postBuild = ''
          rm "$out/bin/t3code-desktop"

          makeWrapper ${
            nixgl.packages.${pkgs.stdenv.hostPlatform.system}.nixGLIntel
          }/bin/nixGLIntel "$out/bin/t3code-desktop" \
            --add-flags "${pkgs.t3code}/bin/t3code-desktop"
        '';
      };
in
{
  home.packages = with pkgs; [
    # Command-line coding agents
    claude-code
    codex
    cursor-cli
    antigravity-cli
    devin-cli
    github-copilot-cli

    # Desktop apps / IDEs
    code-cursor
    antigravity-ide
    antigravity-hub
    devin-desktop
    # t3codePackage
    docker-sbx
  ];
}
