{
  mkShellNoCC,
  git,
  writeShellApplication,
  nh,
  alejandra,
}:
mkShellNoCC {
  name = "Nix Configurations";

  DIRENV_LOG_FORMAT = "";

  packages = [
    git # take a guess
    nh # for upgrading
    alejandra # for formatting

    (writeShellApplication {
      name = "update";
      text = ''
        nix flake update --flake .
      '';
    })

    (writeShellApplication {
      name = "upgrade-now";
      text = ''
        nix flake check --extra-experimental-features nix-command --extra-experimental-features flakes --all-systems && nh os switch
      '';
    })

    (writeShellApplication {
      name = "upgrade-later";
      text = ''
        nix flake check --extra-experimental-features nix-command --extra-experimental-features flakes --all-systems && nh os boot
      '';
    })

    (writeShellApplication {
      name = "push";
      text = ''
        nix flake check && git push
      '';
    })

    (writeShellApplication {
      name = "format";
      text = ''
        alejandra .
      '';
    })

    (writeShellApplication {
      name = "occ";
      text = ''
        sudo docker exec --user www-data nextcloud php occ "$@"
      '';
    })
  ];
}
