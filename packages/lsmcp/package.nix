{
  lib,
  stdenv,
  fetchzip,
  nodejs_22,
  pnpm_9,
  makeWrapper,
}: let
  pnpm = pnpm_9;
in
  stdenv.mkDerivation
  (finalAttrs: {
    pname = "lsmcp";
    version = "0.10.0";

    nodejs = nodejs_22;

    pnpmDeps = pnpm.fetchDeps {
      inherit (finalAttrs) pname version src;
    };

    npmDepsHash = "sha256-h1Khy2ixsFTqnfJv3Xagp4ANo7LLF8W4TUiMxC5bMs0=";

    nativeBuildInputs = [makeWrapper];

    postPatch = ''
      cp ${./package-lock.json} package-lock.json
    '';

    dontNpmBuild = true;

    postInstall = ''
    '';

    passthru = {
      updateScript = ./update.sh;
    };

    meta = with lib; {
      description = "A unified MCP (Model Context Protocol) server that provides advanced code manipulation and analysis capabilities for multiple programming languages through Language Server Protocol integration.";
      homepage = "https://github.com/mizchi/lsmcp";
      downloadPage = "https://www.npmjs.com/package/@mizchi/lsmcp";
      changelog = "https://github.com/mizchi/lsmcp/releases";
      license = licenses.mit;
      sourceProvenance = with lib.sourceTypes; [fromSource];
      maintainers = with maintainers; [];
      mainProgram = "lsmcp";
      platforms = platforms.all;
    };
  })
