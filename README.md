# homebrew-tap

This is a [homebrew](https://brew.sh) [tap](https://docs.brew.sh/Taps) for my projects.

## Installables

[slackmoji](https://github.com/peterldowns/slackmoji)

```bash
brew install peterldowns/tap/slackmoji
# or
brew tap peterldowns/tap
brew install slackmoji
```

[pgmigrate](https://github.com/peterldowns/pgmigrate)

```bash
brew install peterldowns/tap/pgmigrate
# or
brew tap peterldowns/tap
brew install pgmigrate
```

[nix-search-cli](https://github.com/peterldowns/nix-search-cli)

```bash
brew install peterldowns/tap/nix-search-cli
# or
brew tap peterldowns/tap
brew install nix-search-cli
```

[localias](https://github.com/peterldowns/localias)
```bash
brew install peterldowns/tap/localias
# or
brew tap peterldowns/tap
brew install localias
```

## Help

You can install the formula `<formula-name>` by:

```bash
# just install
brew install peterldowns/tap/<formula-name>
# tap then install
brew tap peterldowns/tap
brew install <formula-name>
```

## Contributing / docs / notes

- https://docs.brew.sh/Formula-Cookbook
- https://rubydoc.brew.sh/Formula
- https://docs.brew.sh/Bottles

```bash
# install a local formula
HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_FROM_API=1 brew install --debug --force --verbose ./Formula/pgmigrate.rb
```
