class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.42.0/pulse-cli-macos-arm64.tar.xz"
  sha256 "91629bd7ed6697635863292dc4d3d2de6793d82438b0adc92c5a067843611411"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.42.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "2b52354a47cc3bea49f38a22a0fc5922aeca20c4e08fb091c08db8a1f8f93682"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.42.0/pulse-cli-linux-x64.tar.xz"
      sha256 "988cdc1102cf89e75b42e78db6a2dc6141281d4dc10c530cd0455aba845247ee"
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
