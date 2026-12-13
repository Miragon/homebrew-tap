class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.44.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "a84eceaa8ff55e4addd0984b78cee6c98d2c16350f249e9f1e6d7169e5ae5a9c"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.44.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "5536ec2da2ebedd0289ee66841625e89fb4ce8e955fdc18c47f773845f00a573"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.44.0/pulse-cli-linux-x64.tar.xz"
      sha256 "c410f6acff55338b959071622b74304048679376a1d4a404d809f4ea1a5b2d6a"
    end
  end

  def install
    bin.install "pulse-cli"
    bin.install_symlink bin/"pulse-cli" => "pulse"
    prefix.install "NODE_LICENSE", "THIRD_PARTY_LICENSES.txt"
    generate_completions_from_executable(bin/"pulse", "completion")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pulse --version").strip
    assert_equal version.to_s, shell_output("#{bin}/pulse-cli --version").strip
  end
end
