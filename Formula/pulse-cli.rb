class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.36.0/pulse-cli-macos-arm64.tar.xz"
      sha256 "5b46272c09957627fd14fe92b2339e548bf9da46f964b0d7cffeaae5d64287cb"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.36.0/pulse-cli-macos-x64.tar.xz"
      sha256 "db334f5da001c4e54ba869da85bdd795fdc42fd7cd4a00e1f606eda27f3e771d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.36.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "f26666ddf44ab95ffd741f2974a3a6f8bca7392b071afa12342bdbb11f5ffbdf"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.36.0/pulse-cli-linux-x64.tar.xz"
      sha256 "0cddfac192ec93b7191ab8faf8c2013921b01e481cb69e1b482963cbf7f38924"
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
