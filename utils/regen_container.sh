cd /etc/nixos

doas chattr -R -i /var/lib/machines/nixos
doas machinectl remove nixos
nix build .#nixosConfigurations.container.config.system.build.tarball
doas machinectl import-tar result/tarball/nixos-system-x86_64-linux.tar.xz nixos
