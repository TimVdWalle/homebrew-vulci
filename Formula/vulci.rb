# Phase: Phase 15B CLI, distribution, and quality hardening
class Vulci < Formula
  desc "Reference interpreter for the Vulci programming language"
  homepage "https://github.com/TimVdWalle/vulci-language"
  version "0.18.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.18.0/vulci-0.18.0-macos-arm64"
    sha256 "3f3bf7a841de7d748d80373566e9ca72f7ee0e63a1b835bb21d4ce3f048308c4"
  else
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.18.0/vulci-0.18.0-macos-x64"
    sha256 "af3ae56bc8865e8106a7fe65bed3dee3868076e7be6fdc0fffcab6d8b7b6a496"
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
