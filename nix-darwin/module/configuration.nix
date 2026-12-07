{ user, hostPlatform, homeDirectory, self, nixpkgs, pkgs, ... }:

{
  system = {
    stateVersion = 6;
    primaryUser = user;

    configurationRevision = self.rev or self.dirtyRev or null;
  };

  programs.fish.enable = true;
  environment.shells = [
    pkgs.fish
  ];
  users.users.${user} = {
    shell = pkgs.fish;

    home = homeDirectory;
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs = {
    config.allowUnfree = true;
    inherit hostPlatform;
  };
}
