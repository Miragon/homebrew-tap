class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.37.0/pulse-cli-macos-arm64.tar.xz"
      sha256 "2972329082e5c6e29e7fec5dae97f4724ab0c9cc7c269c41c2485540a5a459bd"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.37.0/pulse-cli-macos-x64.tar.xz"
      sha256 "3a9b538f856ba0cbf035223bfbc688d54bc08f04450eeb3f233dbcc61f2b0a8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.37.0/pulse-cli-linux-arm64.tar.xz"
      sha256 "970f280b360ecb84884e056aa674b9347c65ed1be48462d1beb6583d9deb064b"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.37.0/pulse-cli-linux-x64.tar.xz"
      sha256 "81c4f923ef831c8dba888b2ce99b0ad6c5ce53bdbe78120708d70f232b46304a"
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
