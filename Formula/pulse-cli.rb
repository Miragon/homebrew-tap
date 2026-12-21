class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.45.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "4855333771094b7990482a423a2ab990a4ffa039db1af710a6544468f32131f6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.45.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "78dc64e2ceb0e55f272023242bc906a1cc639d91f9532cb52a84d2ad8ba67f28"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.45.0/pulse-cli-linux-x64.tar.xz"
      sha256 "aa49ecb6eabdca99d059c4b5526dcd056d459bf5ac4e5bd8940338aafb9fc3e7"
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
