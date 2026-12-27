class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.47.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "d72adcc0dca0747fa15c4799b6b9bd72d40b9f2433a809b62134c96f54af58c0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.47.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "7a4bbd6633e4c8d522b87c99458d1ee359bf454529ff1cec6f194d41bb111603"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.47.0/pulse-cli-linux-x64.tar.xz"
      sha256 "7ab3e3f88c2103f5dc428585cb08e2ca51d26c845d9927861f42bd6f396336f9"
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
