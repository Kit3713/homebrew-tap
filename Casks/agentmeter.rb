cask "agentmeter" do
  version "0.9.4"
  sha256 "c809349912a26b83744c85993fdcdb69408ee173b24926ef16fd412cfafdf422"

  url "https://github.com/Kit3713/AgentMeter/releases/download/v#{version}/AgentMeter-#{version}-macOS-arm64.zip"
  name "AgentMeter"
  desc "Monitor AI usage, quotas and system resources"
  homepage "https://github.com/Kit3713/AgentMeter"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AgentMeter.app"
  binary "#{appdir}/AgentMeter.app/Contents/Helpers/agentmeter"
end
