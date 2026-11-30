class BpmnToCode < Formula
  desc "Generates type-safe APIs from BPMN process models and validates them"
  homepage "https://github.com/Miragon/bpmn-to-code"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.1.0/bpmn-to-code-7.1.0-darwin-arm64.zip"
      sha256 "135bd564f9014066dcbe0ab621ac8a85ebecc130efb40f0626ff30b29a890920"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.1.0/bpmn-to-code-7.1.0-darwin-x64.zip"
      sha256 "a0a144e458bb2b90a4f6d190c8da6048ba55f15f2dc771e16982246085ae8ea4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.1.0/bpmn-to-code-7.1.0-linux-arm64.zip"
      sha256 "ca0e0f1919c2b55569aeb9ecb68bb6bcf72efc70ed5c7a6b422826f7964ed73f"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.1.0/bpmn-to-code-7.1.0-linux-x64.zip"
      sha256 "adc8408236293cedf6a21e21776cb71ab88fb677728789231c5127d5615b61f0"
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
