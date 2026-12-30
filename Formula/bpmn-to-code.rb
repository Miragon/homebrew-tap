class BpmnToCode < Formula
  desc "Generates type-safe APIs from BPMN process models and validates them"
  homepage "https://github.com/Miragon/bpmn-to-code"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.2/bpmn-to-code-7.3.2-darwin-arm64.zip"
      sha256 "2f7a81b2a753d68fbe4c48fd3a3aae75350b5f8bf4cedd2941c73a464920a1e4"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.2/bpmn-to-code-7.3.2-darwin-x64.zip"
      sha256 "34d65aa008d6827faa12ecd53cada9faec9d44ffd8effcdf253c4233fc2f8d77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.2/bpmn-to-code-7.3.2-linux-arm64.zip"
      sha256 "e737b7a882c400daac2baa6f978a58f887b1c78d3def811b9202196aa7e18bc3"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.3.2/bpmn-to-code-7.3.2-linux-x64.zip"
      sha256 "758d0447ce7f42be3a7648391f41931ba1e86e4bf303553109f329aa1748c514"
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
