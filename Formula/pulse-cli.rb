class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.43.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "0c9043ee421f640d87bc6abc966f60762553005d3db4defad6de9a485b5b753b"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.43.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "2cb21ac17f5218d339196ecb61301d0e43770596c5c9bb55a722aa38cfc9b82f"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.43.0/pulse-cli-linux-x64.tar.xz"
      sha256 "1f249ca3889ec7e2ae3993fd7ee5b6f00c10b379c1b40bfd4c060b33b2d69fb1"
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
