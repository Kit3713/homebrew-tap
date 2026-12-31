# AgentMeter for Homebrew

[AgentMeter](https://github.com/Kit3713/AgentMeter) helps you track AI usage,
quotas and resource use. Choose the command for your computer. Each command
selects one package in this third-party tap. Review the
[cask](Casks/agentmeter.rb) or [formula](Formula/agentmeter-cli.rb) before
installing.

## Before installing

Quit any running AgentMeter app. If you already run a headless collector,
keep its startup configuration handy and stop it before switching packages.
Check which commands and app copies are present.

```sh
type -a agentmeter
ls -ld "$HOME/.local/bin/agentmeter" "$(brew --prefix)/bin/agentmeter"
```

A missing entry is fine on a new installation. An older user-owned command
can take precedence over Homebrew. Keep one installation method and resolve
existing links deliberately. Avoid forcing an overwrite.

## Mac

AgentMeter requires Apple silicon and macOS 14 Sonoma or newer.
[Homebrew support](https://docs.brew.sh/Support-Tiers) for Sonoma is
limited. The [Mac installer and ZIP](https://github.com/Kit3713/AgentMeter/releases/latest)
are alternatives. Check both
`/Applications/AgentMeter.app` and `~/Applications/AgentMeter.app`. Before
switching from the installer, a ZIP or a source build, quit the old app,
review its login items and move the old copy aside. Preserve any data you
want to keep.

```sh
brew install --cask kit3713/tap/agentmeter
"$(brew --prefix)/bin/agentmeter" --version --json
```

The cask places the app in Homebrew's app directory and links its bundled
helper as `agentmeter`. For a user-owned app directory, choose
`brew install --cask --appdir="$HOME/Applications" kit3713/tap/agentmeter`
instead of the default install command. Keep that directory consistent on
upgrades. The cask uses the release ZIP and leaves macOS quarantine and
Gatekeeper checks enabled. If macOS blocks it, stop and check the release
and signature.

Open the installed app once to review sources. On launch the app may
create its own `~/.local/bin/agentmeter` link if that name is free. It
leaves any existing link alone. Check **Diagnostics** and `type -a agentmeter`
after switching copies. Verify any status line, plugin or login item still
points to the intended installation.

## Linux CLI

Use x86-64 Linux compatible with the Ubuntu 24.04 release build. The
headless distribution needs a compatible system runtime, including glibc
and SQLite. It ships the AgentMeter engine and Swift and Qt runtime
libraries. No display server or FUSE is required.

```sh
brew install --formula kit3713/tap/agentmeter-cli
"$(brew --prefix)/bin/agentmeter" --version --json
brew test kit3713/tap/agentmeter-cli
```

The launcher, libraries and license files stay together under the formula's
`libexec` directory. Use the linked command. Copying just the executable
breaks library discovery. If a service or restricted SSH login has a
different PATH, use the stable absolute path printed by
`echo "$(brew --prefix)/bin/agentmeter"`. No service starts on installation.

## Updates and removal

Use the matching Homebrew package for updates. Quit the app or stop the
old collector first, then reopen the app or restart one collector. Avoid
running duplicate collectors against the same profile.

```sh
brew update
brew upgrade --cask kit3713/tap/agentmeter
```

On Linux replace the upgrade line with
`brew upgrade --formula kit3713/tap/agentmeter-cli`.
To remove a package, use `brew uninstall --cask kit3713/tap/agentmeter`
on Mac or `brew uninstall --formula kit3713/tap/agentmeter-cli` on Linux.
These definitions contain no profile cleanup. Check any separately managed
user link or startup entry afterward.

## Release provenance

The package definitions pin SHA-256 digests from
[AgentMeter releases](https://github.com/Kit3713/AgentMeter/releases).
The Mac release uses a signed and notarized app. The Linux archive is
unsigned. A digest verifies that the bytes match the selected artifact.
A tap can execute code with your account's permissions. See
[Homebrew tap trust](https://docs.brew.sh/Tap-Trust) and the
[AgentMeter setup guide](https://github.com/Kit3713/AgentMeter#readme).
