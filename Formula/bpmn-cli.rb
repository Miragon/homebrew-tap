class BpmnCli < Formula
  desc "AI-friendly CLI for editing BPMN 2.0 models semantically"
  homepage "https://github.com/Miragon/bpmn-cli"
  url "https://registry.npmjs.org/@miragon/bpmn-cli/-/bpmn-cli-0.11.1.tgz"
  sha256 "54f48fdf32506a4764e67c28ff6efb41f601f9a0efb12224463ad15087375cdc"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    system bin/"bpmn", "--help"
  end
end
