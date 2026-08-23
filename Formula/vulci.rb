# Phase: Phase 15B CLI, distribution, and quality hardening
class Vulci < Formula
  desc "Reference interpreter for the Vulci programming language"
  homepage "https://github.com/TimVdWalle/vulci-language"
  version "0.19.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.19.0/vulci-0.19.0-macos-arm64"
    sha256 "53df5abfcfbbc4932e71293985f95a8b5e714e73c9e52974a93e003b7488a4e1"
  else
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.19.0/vulci-0.19.0-macos-x64"
    sha256 "7e1b30c5e84b3c3ad27aa1a9f0bef2cc008fa706d74e5837771af96691d21275"
  end

  def install
    architecture = Hardware::CPU.arm? ? "arm64" : "x64"
    bin.install "vulci-#{version}-macos-#{architecture}" => "vulci"
    chmod 0755, bin/"vulci"
  end

  test do
    assert_equal "Vulci #{version}", shell_output("#{bin}/vulci --version").strip
  end
end
