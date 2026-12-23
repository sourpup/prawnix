{
  pkgs,
  sources,
  self,
  user,
  ...
}:
let
in
{
  imports = [
    "${sources.minnixsoda}/nix/nixos-module.nix"
  ];

  users.users.${user}.extraGroups = [ "kvm" ];

  environment.systemPackages = [
    (pkgs.callPackage "${sources.minnixsoda}/nix/package.nix" { })
  ];

  minnixsoda = {
    providers = {
      eternalseptember = {
        api = "openai";
        baseUrl = "http://ray:8080/v1";
        # auth = TODO
      };
    };

    vms = {
      localvm = {
        cpus = 2;
        mem = "4G";
        disk = "30G";
        homeDisk = "1G";
        persist = "full";

        nixpkgs = sources.nixpkgs-unstable;
        packages = [
          pkgs.git
          pkgs.helix
          pkgs.coreutils
          pkgs.bashInteractive
          pkgs.ripgrep
          pkgs.python3
        ];

        extraConfig = {
          imports = [ (self + /modules/pi/soda-pi-qwen.nix) ];
          programs.git.enable = true;
        };

        policy = {
          rules = [
            {
              kind = "domain";
              name = "github.com";
              ports = "443";
            }
            {
              kind = "domain";
              name = "raw.githubusercontent.com";
              ports = "443";
            }
            {
              kind = "domain";
              name = "crates.io";
              ports = "443";
            }
            {
              kind = "domain";
              name = "cache.nixos.org";
              ports = "443";
            }
            {
              kind = "domain";
              name = "channels.nixos.org";
              ports = "443";
            }
            {
              kind = "domain";
              name = "tarballs.nixos.org";
              ports = "443";
            }
            {
              kind = "domain";
              name = "duckduckgo.com";
              ports = "443";
            }
            {
              kind = "domain";
              name = "google.com";
              ports = "443";
            }
            {
              kind = "domain";
              name = "duckduckgo.com";
              ports = "443";
            }
            {
              kind = "domain";
              name = "reddit.com";
              ports = "443";
            }
            {
              kind = "domain";
              name = "searx.be";
              ports = "443";
            }
            {
              kind = "domain";
              name = "releases.nixos.org";
              ports = "443";
            }
          ];
        };

        gateway = {
          enable = true;
          quota = "unlimited";
          models = [
            {
              alias = "default";
              provider = "eternalseptember";
              model = "esept-big";
            }
          ];
        };
      };
    };
  };
}
