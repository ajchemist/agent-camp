# Leonxlnx/taste-skill, pinned by commit (no releases upstream).
# The designer curated agent reads its skills from this store path.
{ pkgs }:
let
  version = "0-unstable-2026-11-26";
in
{
  inherit version;
  src = pkgs.fetchFromGitHub {
    name = "taste-${version}";
    owner = "Leonxlnx";
    repo = "taste-skill";
    rev = "952435f63acece7d2fcb4b4d3c1786c1c43603e0";
    hash = "sha256-22LVY5lODS5L+Oj69bf9zENZNwoBjA05SmM054F+O4Y=";
  };
}
