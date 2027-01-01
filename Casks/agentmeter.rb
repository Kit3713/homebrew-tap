cask "agentmeter" do
  version "0.9.5"
  sha256 "9615226d2eb837c9c60fecb6992ac156cf082085043799b185909ad8b794a8de"

  url "https://github.com/Kit3713/AgentMeter/releases/download/v#{version}/AgentMeter-#{version}-macOS-arm64.zip"
  name "AgentMeter"
  desc "Monitor AI usage, quotas and system resources"
  homepage "https://github.com/Kit3713/AgentMeter"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AgentMeter.app"
  binary "#{appdir}/AgentMeter.app/Contents/Helpers/agentmeter"
end
