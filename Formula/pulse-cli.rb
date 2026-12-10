class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.40.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "53443e06bbf07175a9dc734c677324dbd897490b452875f63580f5d373896980"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.40.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "793d173e236b5360927d89faa4e85551aad7ea1777573a992485025d20faa8d1"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.40.0/pulse-cli-linux-x64.tar.xz"
      sha256 "4e6adb39ddd86581fe4a6b996e1d3b798070c426c09238a0c32df5da9c41364f"
    end
  end

  def install
    bin.install "pulse-cli"
    bin.install_symlink bin/"pulse-cli" => "pulse"
    prefix.install "NODE_LICENSE", "THIRD_PARTY_LICENSES.txt"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pulse --version").strip
    assert_equal version.to_s, shell_output("#{bin}/pulse-cli --version").strip
  end
end
