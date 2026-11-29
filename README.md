# My dotfiles

Nix와 Home Manager가 필요합니다.

`~/.config/nix/nix.conf`에 다음 줄을 추가해 flake를 활성화합니다.

```ini
extra-experimental-features = nix-command flakes
```

```sh
mkdir -p ~/.config
git clone https://github.com/dotoleeoak/dotfiles.git ~/.config/home-manager
cd ~/.config/home-manager
home-manager switch --impure
```

처음 적용할 때 기존 설정 파일과 충돌하면 `-b backup` 옵션으로 백업할 수 있습니다.
