class BpmnToCode < Formula
  desc "Generates type-safe APIs from BPMN process models and validates them"
  homepage "https://github.com/Miragon/bpmn-to-code"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.2.1/bpmn-to-code-7.2.1-darwin-arm64.zip"
      sha256 "fe0a21f1674ab1c7afcc614e692b0a270fea84e90a4694ab8ab0add939717b18"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.2.1/bpmn-to-code-7.2.1-darwin-x64.zip"
      sha256 "994cae43f9cb6058b73e4192cd8a1c8e280fc9b99113c5a719c75d4fd1d0b683"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.2.1/bpmn-to-code-7.2.1-linux-arm64.zip"
      sha256 "c36749cc41d9c4ddb5af8129676e3b30b69ab932d9537ab071802b33c4c99ff0"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.2.1/bpmn-to-code-7.2.1-linux-x64.zip"
      sha256 "8135260e1df74bd261f7d9a687d67510bd806265d3a173047d46a7b2122764f4"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/bpmn-to-code"
  end

  test do
    assert_equal "bpmn-to-code version #{version}", shell_output("#{bin}/bpmn-to-code --version").strip
  end
end
