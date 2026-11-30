class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.35.0/pulse-cli-macos-arm64.tar.xz"
      sha256 "a714ddecd34021ecca5e1f5d2c3c73d30f9152fb9a548d7c7615fa52d13ef9b9"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.35.0/pulse-cli-macos-x64.tar.xz"
      sha256 "fbfa9ec8d807789cbbe5881cf0d216d5254f9bda33db536cd29f28c196a3258d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.35.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "f3e6147246831097ab3be6199df655de5f51142d1bf2523fc8be7e63df9c7d1d"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.35.0/pulse-cli-linux-x64.tar.xz"
      sha256 "a698f467bc3d80e6c58a70423c7732a073b076b75e8c6894d67f7c592973cede"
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
