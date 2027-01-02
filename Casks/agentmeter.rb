cask "agentmeter" do
  version "0.9.6"
  sha256 "acd4d73f7573f70048ad88ebf0eaba0e1b98804a8c634ba97418d66491adec8e"

  url "https://github.com/Kit3713/AgentMeter/releases/download/v#{version}/AgentMeter-#{version}-macOS-arm64.zip"
  name "AgentMeter"
  desc "Monitor AI usage, quotas and system resources"
  homepage "https://github.com/Kit3713/AgentMeter"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AgentMeter.app"
  binary "#{appdir}/AgentMeter.app/Contents/Helpers/agentmeter"
end
