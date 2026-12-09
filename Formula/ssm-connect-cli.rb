class SsmConnectCli < Formula
  desc "Headless shell and command access to SSM Connect workstations"
  homepage "https://github.com/vhco-pro/ssm-connect"
  version "0.0.0"

  # Bumped automatically by .github/workflows/sync-cli-formula.yml, which reads the newest stable
  # vhco-pro/ssm-connect release that carries the CLI ZIP. Do not edit version/sha256 by hand.
  # 0.0.0 stands until the first such release; the sync replaces it.
  url "https://github.com/vhco-pro/ssm-connect/releases/download/v#{version}/ssm-connect-cli-#{version}-macos-arm64.zip"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "bin/ssm-connect-cli"
    # The CLI resolves its own symlink and finds its proxy and plugin in ../libexec/ssm-connect-cli.
    libexec.install "libexec/ssm-connect-cli"
    prefix.install "LICENSE", "ThirdPartyNotices.txt", "session-manager-plugin"
  end

  test do
    assert_match "profiles", shell_output("#{bin}/ssm-connect-cli --help")
    assert_match "\"schema_version\"", shell_output("#{bin}/ssm-connect-cli profiles --json")
  end
end
