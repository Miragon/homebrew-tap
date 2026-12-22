class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.45.1/pulse-cli-macos-arm64.tar.xz"
  sha256 "332debe4fb054cc1ff64014ae11a2146a56bb4013630a2fbedfbbb420bb0c0c5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.45.1/pulse-cli-linux-arm64.tar.xz"
      sha256 "f31dfabc5f2fcfed9895bc630ae84d0e6deb19617b241188f74bb73f2e82033c"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.45.1/pulse-cli-linux-x64.tar.xz"
      sha256 "c0a8b82c2c5c209dc902311cec75f7921ed123be0f40ec18bad9e86e6fba4514"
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
