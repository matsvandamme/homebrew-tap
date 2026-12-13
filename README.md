# Homebrew tap

Casks by Matthieu Van Damme.

```sh
brew tap matsvandamme/tap
brew trust --cask matsvandamme/tap/vmat-vna
brew install --cask vmat-vna
```

Homebrew loads casks from taps outside its own only once you trust them: the second line does
that for this one cask.

| Cask | |
|---|---|
| [`vmat-vna`](Casks/vmat-vna.rb) | [VMAT VNA](https://github.com/matsvandamme/vmat-vna): run a SYSJOINT NanoVNA-F V2 or a NanoVNA-H vector network analyser from a Mac, with its command-line tool as `vna` |
