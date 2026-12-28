HOST := marsnix

boot:
	sudo nixos-rebuild boot --flake .#$(HOST)

switch:
	sudo nixos-rebuild switch --flake .#$(HOST)

dry-build:
	sudo nixos-rebuild dry-build --flake .#$(HOST)

update:
	nix flake update

.PHONY: boot switch dry-build update
