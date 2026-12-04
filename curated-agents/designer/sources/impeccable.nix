# pbakaus/impeccable, pinned by the skill-v4.5.2 release's commit.
# The designer curated agent reads its skills from this store path.
{ pkgs }:
let
  version = "4.13.2";
in
{
  inherit version;
  src = pkgs.fetchFromGitHub {
    name = "impeccable-${version}";
    owner = "pbakaus";
    repo = "impeccable";
    rev = "179c3919db60d1b097268e241c96cd198698a929";
    hash = "sha256-TzQDuHoZMqWWbyMQpz3thaNkl0aSKwEJ+QgcqimQSxk=";
  };
}
