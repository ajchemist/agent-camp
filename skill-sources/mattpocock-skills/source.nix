# mattpocock/skills, pinned by the release's commit. Bump with
# `ci/bump.py mattpocock-skills` (rev and hash from the latest release).
{ pkgs }:
let
  version = "1.3.2";
in
{
  inherit version;
  src = pkgs.fetchFromGitHub {
    name = "mattpocock-skills-${version}";
    owner = "mattpocock";
    repo = "skills";
    rev = "d1478fcb140db0b93c0c8df17bcfd311844749d0";
    hash = "sha256-ej0ATi0BWaAx+83dBwgCQxr9J2L2qEwKhUIeIRJ03Go=";
  };
}
