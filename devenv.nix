{ pkgs, ... }:

{
  packages = with pkgs; [
    just
    nodejs_26
    pnpm
  ];

  scripts.preview.exec = "pnpm exec zenn preview --open";
  scripts.lint.exec = "pnpm textlint articles/**/*.md";

  enterShell = ''
    if [ ! -d node_modules ]; then
      pnpm install
    fi
  '';
}
