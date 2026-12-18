{ lib, ... }:
{
imports = [ ./hardware-configuration.nix ];
networking.hostName = "desktop";

boot.loader.timeout = lib.mkForce 10;
boot.loader.systemd-boot.consoleMode = "max";

}
