cask "agentmeter" do
  version "0.9.7"
  sha256 "8b995029b25173a5bf48c22a378047cf4447368eaab2cf438b9f66b5791bdf53"

  url "https://github.com/Kit3713/AgentMeter/releases/download/v#{version}/AgentMeter-#{version}-macOS-arm64.zip"
  name "AgentMeter"
  desc "Monitor AI usage, quotas and system resources"
  homepage "https://github.com/Kit3713/AgentMeter"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AgentMeter.app"
  binary "#{appdir}/AgentMeter.app/Contents/Helpers/agentmeter"
end
