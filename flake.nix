{
  description = "cruxiehw — Java homework dev shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        jdk = pkgs.jdk25;
      in {
        devShells.default = pkgs.mkShell {
          packages = [
            jdk
            pkgs.gradle
          ];

          shellHook = ''
            export JAVA_HOME=${jdk.home}
            echo "java:    $(java -version 2>&1 | head -n1)"
            echo "gradle:  $(gradle --version | grep -E '^Gradle' || echo 'not found')"
            echo "run:     ./gradlew test"
          '';
        };
      });
}
