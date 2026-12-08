class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.36.1/pulse-cli-macos-arm64.tar.xz"
      sha256 "b6f7c5c92cd232f7f62af200c4364a129aad60612a7c2497ceec5c1d18a5f6d4"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.36.1/pulse-cli-macos-x64.tar.xz"
      sha256 "bc9e4876e15118431d0bb97a6b407d3f7bef49d7152c4c0d0bfceb05e8dd3139"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.36.1/pulse-cli-linux-arm64.tar.xz"
      sha256 "9546e457a3d65f044b5209fdae9d549961ae3cad456a19980fed075f5c33ff1d"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.36.1/pulse-cli-linux-x64.tar.xz"
      sha256 "3de26db0404314c9a8cecd139ff37a0fc4040c2b1813a86f5adc5fe14d40ea80"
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
