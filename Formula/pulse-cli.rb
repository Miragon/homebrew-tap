class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.46.2/pulse-cli-macos-arm64.tar.xz"
  sha256 "bda93d82ee63cade95e7737f9788312b0cd3b61d8868178bdbe0dd095a58c9df"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.46.2/pulse-cli-linux-arm64.tar.xz"
      sha256 "f0842ce4c9b6c5fd16730b84c6c4275a069fb78707cfbba67e3253cb5ea47df2"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.46.2/pulse-cli-linux-x64.tar.xz"
      sha256 "4f89e4260f00165de261e5c3ae3eb90408543401122a74e6bb5bb24f14d612e8"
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
