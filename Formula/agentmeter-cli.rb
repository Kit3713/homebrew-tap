class AgentmeterCli < Formula
  desc "Monitor AI usage, quotas and system resources from the terminal"
  homepage "https://github.com/Kit3713/AgentMeter"
  url "https://github.com/Kit3713/AgentMeter/releases/download/v0.9.4/AgentMeter-0.9.4-Linux-x86_64-CLI.tar.gz"
  sha256 "3c06b1cb68888b58138c8ee8f89f11e02c68067a8f3a59a6af8632c61ca8d926"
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
