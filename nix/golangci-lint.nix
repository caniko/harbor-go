{
  pkgs,
  buildGoModule,
}: let
  version = "2.16.0";
in
  # Go 1.27.4 emits export data v5, which golangci-lint 2.13.1 cannot decode.
  # Hashes originate from Nixpkgs 1e69be93f90631933f1b6cb823bc985c152d2575.
  (pkgs.golangci-lint.override {buildGo127Module = buildGoModule;}).overrideAttrs (old: {
    inherit version;
    src = pkgs.fetchFromGitHub {
      owner = "golangci";
      repo = "golangci-lint";
      tag = "v${version}";
      hash = "sha256-MV8BIrJuQ+mmWYJtqPtbE9uoAO6L2aWWUa3YtKSJMRs=";
    };
    vendorHash = "sha256-WOcX/P3RmGvyDFk7kNF/AcBGQSQRkE+CyCcqaFGNUgc=";
    ldflags = ["-s" "-w" "-X main.version=${version}" "-X main.commit=v${version}" "-X main.date=1970-01-01T00:00:00Z"];
    meta = old.meta // {changelog = "https://github.com/golangci/golangci-lint/blob/v${version}/CHANGELOG.md";};
  })
