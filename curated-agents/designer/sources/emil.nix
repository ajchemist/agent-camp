# emilkowalski/skills, pinned by commit (no releases upstream).
# The designer curated agent reads its skills from this store path.
{ pkgs }:
let
  version = "0-unstable-2026-12-02";
in
{
  inherit version;
  src = pkgs.fetchFromGitHub {
    name = "emil-${version}";
    owner = "emilkowalski";
    repo = "skills";
    rev = "f2a50de0df80919bea4a498af1c7d2b38bce5ebf";
    hash = "sha256-TTYePZ5QaIpjDNs7B2TdaTwdpoE6H1SDhrMR/JSa+MM=";
  };
}
