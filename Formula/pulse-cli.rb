class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.39.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "ca9256865fe8edcc5c2bcf2ddb4b6feff50cb340a3e1acdd2fdc35670238b188"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.39.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "3e056e073820828f8bf74fcb3c6edb5a9fbb9949f112ab170c5e59d8e504f12c"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.39.0/pulse-cli-linux-x64.tar.xz"
      sha256 "d707db2949e8158e53cffac6633cc118629be26858b8c330534f21d43c0faba4"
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
