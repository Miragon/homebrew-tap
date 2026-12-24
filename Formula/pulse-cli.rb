class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.46.1/pulse-cli-macos-arm64.tar.xz"
  sha256 "6d5b7c3f93d49fb064ff380f4d346be03abd5a33d01b85d53c65f5bbb5911a1b"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.46.1/pulse-cli-linux-arm64.tar.xz"
      sha256 "b545dafb88eb0dcc42f04a727225a4139a825cb2bb814e7e8083367b68516419"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.46.1/pulse-cli-linux-x64.tar.xz"
      sha256 "eabc4ac107d3aa666c55ab98c08262672564277ca812fae9c081062ef7dea132"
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
