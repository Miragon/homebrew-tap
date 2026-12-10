class BpmnToCode < Formula
  desc "Generates type-safe APIs from BPMN process models and validates them"
  homepage "https://github.com/Miragon/bpmn-to-code"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.2.0/bpmn-to-code-7.2.0-darwin-arm64.zip"
      sha256 "8e4127ef20f940f46ebec47a2858beb226998ec8c2a025261d12c8d2cf0edc9a"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.2.0/bpmn-to-code-7.2.0-darwin-x64.zip"
      sha256 "d3631f610ec13a517bd84e99f69cd8acc76cf0b5e7815aeb26da40e99ffa0bdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.2.0/bpmn-to-code-7.2.0-linux-arm64.zip"
      sha256 "8a2f09c2bcbba8cf1298cb3262388e1b750facf083a0d83d90abb2077fcf9a53"
    end
    on_intel do
      url "https://github.com/Miragon/bpmn-to-code/releases/download/v7.2.0/bpmn-to-code-7.2.0-linux-x64.zip"
      sha256 "afc14adc4e235ec738e58fd08afc568afe5c24c3995317957df9b201e888afaf"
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
