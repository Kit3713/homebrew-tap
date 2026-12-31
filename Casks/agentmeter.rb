cask "agentmeter" do
  version "0.9.3"
  sha256 "dea089cad70714a26ee77dec17104cb5b72ccfaf82e75cc4da3dc7fa7eceab79"

  url "https://github.com/Kit3713/AgentMeter/releases/download/v#{version}/AgentMeter-#{version}-macOS-arm64.zip"
  name "AgentMeter"
  desc "Monitor AI usage, quotas and system resources"
  homepage "https://github.com/Kit3713/AgentMeter"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AgentMeter.app"
  binary "#{appdir}/AgentMeter.app/Contents/Helpers/agentmeter"
end
