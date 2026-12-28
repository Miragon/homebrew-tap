class PulseCli < Formula
  desc "AI-first CLI for the Camunda 7 REST API (Operaton, CIB seven, Camunda 7)"
  homepage "https://miragon.github.io/pulse/cli/"
  url "https://github.com/Miragon/pulse/releases/download/v0.47.1/pulse-cli-macos-arm64.tar.xz"
  sha256 "482428ff27a393ce2555278939127ecb233ef6a694107d91d0ddf66545482a1a"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/pulse/releases/download/v0.47.1/pulse-cli-linux-arm64.tar.xz"
      sha256 "3890effe24e3bee02b2a4fd4f4c92f0e124af2062fb9c8408c63ac6412dae716"
    end
    on_intel do
      url "https://github.com/Miragon/pulse/releases/download/v0.47.1/pulse-cli-linux-x64.tar.xz"
      sha256 "547220ae837770e6a18bb0ff715158e23f6e7f082367a3c909ff3749e2fc71e2"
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
