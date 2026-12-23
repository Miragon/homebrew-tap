class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.46.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "7d61ab7fbb93f66c5c9bf955779b2bc1d935436627fb526f655ff84078dc171c"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.46.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "b123d6cba431c770fb5fe7af6b76b3e0d04955d2c39ce8cd7e40fc9a3d534b00"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.46.0/pulse-cli-linux-x64.tar.xz"
      sha256 "58cd41a79171848350bda8a78550f450c2e54a53456078a268cfc80e3f2c11c0"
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
