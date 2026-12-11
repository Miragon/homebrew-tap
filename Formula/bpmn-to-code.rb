class BpmnToCode < Formula
  desc "Generates type-safe APIs from BPMN process models and validates them"
  homepage "https://github.com/Miragon/bpmn-to-code"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.0/bpmn-to-code-7.3.0-darwin-arm64.zip"
      sha256 "0263e30edc6e1e42375b63f11a12aca24a8ce3ebe1490db1b3ac0e05da5269b7"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.0/bpmn-to-code-7.3.0-darwin-x64.zip"
      sha256 "4b657b4c41bb62f027a5802ef4c9a45644cd42c754a2db7b8ca4cbfec9c3c16c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.0/bpmn-to-code-7.3.0-linux-arm64.zip"
      sha256 "c766a029e48e78108bb7ede39b1f3ebb743f46e7ebf37493f41ff12586739781"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.0/bpmn-to-code-7.3.0-linux-x64.zip"
      sha256 "19448306a4b5bad4c9be411a21e044ddb5c6a397ebb340818aef5cc97505ede9"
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
