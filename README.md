# vhco-pro Homebrew Tap

Homebrew tap for [vhco-pro](https://github.com/vhco-pro) tools.

## SSM Connect

macOS menu-bar app that automates AWS SSO + EC2 + SSM tunnel + DCV auto-login for cloud
workstations. ([source](https://github.com/vhco-pro/ssm-connect))

```bash
brew install --cask vhco-pro/tap/ssm-connect
```

Ad-hoc signed (not notarized) — approve via Gatekeeper on first launch:
`xattr -dr com.apple.quarantine "/Applications/SSMConnect.app"` or right-click → Open.

### SSM Connect CLI

Headless `ssm-connect-cli` for terminals and agents: open a shell or run one command on an SSM
Connect workstation profile, with no GUI. Apple silicon, macOS 14 or later.

```bash
brew install vhco-pro/tap/ssm-connect-cli
```
