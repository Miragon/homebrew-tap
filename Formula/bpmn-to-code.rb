class BpmnToCode < Formula
  desc "Generates type-safe APIs from BPMN process models and validates them"
  homepage "https://github.com/Miragon/bpmn-to-code"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.1/bpmn-to-code-7.3.1-darwin-arm64.zip"
      sha256 "a3d9c8bffdaf27c9ee15d503cc69035590c01a51fa1f456baa4b8e505b2dc984"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.1/bpmn-to-code-7.3.1-darwin-x64.zip"
      sha256 "e13c1b59b4f034175a2ec21c0c346ea36322d51a94892d54b80595aa9957e753"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.1/bpmn-to-code-7.3.1-linux-arm64.zip"
      sha256 "2d6406c9e626ced9decebed337e669c159a272645f1dda96bb2dfe85da5a59b8"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.1/bpmn-to-code-7.3.1-linux-x64.zip"
      sha256 "9a0c4df2827982d573b5bfa0fafcf44cb1c17cab758561be4e5688e660c78b91"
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
