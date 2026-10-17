{ config, pkgs, lib, ... }:
{
  # provides mount.cifs
  environment.systemPackages = [
    pkgs.cifs-utils
  ];

  # Combine username + the existing sops-managed nas_password secret into a
  # proper cifs credentials file, without ever letting the plaintext touch
  # the Nix store (sops.placeholder is substituted only in the rendered
  # file on-target at activation time).
  sops.templates."smb-truenas-family.conf" = {
    content = ''
      username=Luca
      password=${config.sops.placeholder.nas_password}
    '';
    owner = "root";
    group = "root";
    mode = "0400";
  };

  fileSystems."/mnt/truenas/family" = {
    device = "//192.168.1.152/Family";
    fsType = "cifs";
    options = [
      "credentials=${config.sops.templates."smb-truenas-family.conf".path}"
      "uid=lucas"
      "gid=users"
      "file_mode=0664"
      "dir_mode=0775"
      # on-demand mount: never block or fail boot if the NAS is offline
      "noauto"
      "x-systemd.automount"
      "x-systemd.idle-timeout=600"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=10s"
      "_netdev"
      "nofail"
    ];
  };
}
