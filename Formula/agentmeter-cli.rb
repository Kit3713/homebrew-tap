class AgentmeterCli < Formula
  desc "Monitor AI usage, quotas and system resources from the terminal"
  homepage "https://github.com/Kit3713/AgentMeter"
  url "https://github.com/Kit3713/AgentMeter/releases/download/v0.9.5/AgentMeter-0.9.5-Linux-x86_64-CLI.tar.gz"
  sha256 "5d4438ff7634155de14c362b763605b1d74a45c57124ea00796cf37131c41b8d"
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
