# NixOS Configuration

Flake-based NixOS configuration for my desktop.

## Usage

Apply the configuration:

```bash
sudo nixos-rebuild switch --flake .#nixos
```

Update flake inputs:

```bash
nix flake update
```

## License

Licensed under the [MIT License](LICENSE).
