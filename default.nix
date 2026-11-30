{stdenv, lib,
buildGoModule, fetchFromGitLab,
system,
...}:

buildGoModule rec {
  pname = "renovate-pretty-log";
  version = "0.8.2"; # renovate: datasource=gitlab-tags depName=tanna.dev/renovate-pretty-log

  src = fetchFromGitLab {
    owner = "tanna.dev";
    repo = "renovate-pretty-log";
    rev = "v${version}";
    hash = "sha256-hfGmIGbqbMRLZ/UsVyJCcdGsBs0bc56hAdOzer2TgoM=";
  };

  vendorHash = "sha256-BZPZy8mL5XKn0+PenHcsPQ0j6c2NanS1JpV+zeXXcck=";

  subPackages = [
    "cmd/renovate-pretty-log"
    "cmd/renovate-pretty-log-tui"
    "cmd/renovate-text-to-json"
  ];

  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  meta = with lib; {
    description = "Two utilities for exploring Renovate debug log files.";
    homepage = "https://gitlab.com/tanna.dev/renovate-pretty-log";
    license = licenses.asl20;
    platforms = with platforms; [ system ];
    sourceProvenance = with sourceTypes; [ fromSource ];
    mainProgram = "renovate-pretty-log";
  };
}
