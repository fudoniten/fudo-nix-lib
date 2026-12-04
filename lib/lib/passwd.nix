{ pkgs, ... }:

with pkgs.lib;
let
  generate-stablerandom-passwd = name:
    { seed, length ? 20, ... }:
    pkgs.stdenv.mkDerivation {
      name = "${name}-stablerandom-passwd";

      phases = [ "installPhase" ];

      buildInputs = with pkgs; [ pwgen ];

      installPhase = ''
        echo "${name}-${seed}" > seedfile
        pwgen --secure --num-passwords=1 -H seedfile ${
          toString length
        } | tr -d '\n' > $out
      '';
    };

in {
  stablerandom-passwd-file = name: seed:
    builtins.toPath "${generate-stablerandom-passwd name { seed = seed; }}";
}
