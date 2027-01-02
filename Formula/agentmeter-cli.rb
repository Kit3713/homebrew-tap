class AgentmeterCli < Formula
  desc "Monitor AI usage, quotas and system resources from the terminal"
  homepage "https://github.com/Kit3713/AgentMeter"
  url "https://github.com/Kit3713/AgentMeter/releases/download/v0.9.6/AgentMeter-0.9.6-Linux-x86_64-CLI.tar.gz"
  sha256 "2834b504110db21e3be6f78e13e4834b134d14a95dc4951f3d5d01fb41c7523e"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  conflicts_with "kit3713/tap/agentmeter-desktop", because: "both install the agentmeter command"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"agentmeter"
  end

  test do
    assert_path_exists libexec/"lib/libAgentMeterEngine.so"
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/agentmeter --version --json")).fetch("version")
    assert_includes JSON.parse(shell_output("#{bin}/agentmeter help --json")).fetch("commands"), "manage"
  end
end
