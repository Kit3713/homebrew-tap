class AgentmeterDesktop < Formula
  desc "Monitor AI agents and their child processes on the Linux desktop or CLI"
  homepage "https://github.com/Kit3713/AgentMeter"
  url "https://github.com/Kit3713/AgentMeter/releases/download/v0.9.4/AgentMeter-0.9.4-Linux-x86_64.AppImage", using: :nounzip
  version "0.9.4"
  sha256 "5752da4afd9adda4d152990ad8007d8ad7795ba96161cc32be208ce9d2689af1"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  conflicts_with "kit3713/tap/agentmeter-cli", because: "both install the agentmeter command"

  def install
    # Unpack the verified release once. AppRun locates its libraries relative
    # to its real directory and accepts both GUI and command-line arguments.
    image = Pathname("AgentMeter-#{version}-Linux-x86_64.AppImage")
    chmod 0755, image
    system image.expand_path, "--appimage-extract"
    libexec.install Dir["squashfs-root/*"]
    (bin/"agentmeter").write_env_script libexec/"AppRun", {}

    desktop = libexec/"agentmeter.desktop"
    inreplace desktop do |s|
      s.gsub! "Exec=AgentMeterDesktop", "Exec=\"#{opt_bin}/agentmeter\""
      s.gsub! "Icon=agentmeter", "Icon=#{opt_libexec}/agentmeter.png"
    end
    (share/"applications").install desktop
  end

  def caveats
    <<~EOS
      Run agentmeter to open the desktop, or agentmeter -q for a CLI reading.
      The desktop requires x86-64 Linux compatible with Ubuntu 24.04, X11 or
      XWayland, desktop graphics libraries and libxcb-cursor0.
      For servers without desktop libraries, use kit3713/tap/agentmeter-cli instead.
    EOS
  end

  test do
    assert_path_exists libexec/"usr/bin/AgentMeterDesktop"
    assert_path_exists libexec/"usr/lib/libAgentMeterEngine.so"
    assert_path_exists share/"applications/agentmeter.desktop"
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/agentmeter --version --json")).fetch("version")
    assert_includes JSON.parse(shell_output("#{bin}/agentmeter help --json")).fetch("commands"), "manage"
  end
end
