class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.41.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "b67b1d833f5ecfc69f2d604a94c2b5c05d77686ae9c30f111ad7194086b07091"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.41.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "c36633ae33005a7a8cb6385356982edf36b0702ff1bc0ebcda3baa7d08f62cef"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.41.0/pulse-cli-linux-x64.tar.xz"
      sha256 "49f138d39b0714ee967204f9c05642e36c539ddff13a2f3e8743c875f313c5ca"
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
