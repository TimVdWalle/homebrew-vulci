# Phase: Phase 15B CLI, distribution, and quality hardening
class Vulci < Formula
  desc "Reference interpreter for the Vulci programming language"
  homepage "https://github.com/TimVdWalle/vulci-language"
  version "0.17.1"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.17.1/vulci-0.17.1-macos-arm64"
    sha256 "0bfb48b58605ab3278e5e947c3bcd1f1c0f0fdd5366f609d2d2fe154ece8d26d"
  else
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.17.1/vulci-0.17.1-macos-x64"
    sha256 "98c63bb600c7f89b11ffa77996acf01cdb19a26dfba07855c4b7dbd46c6d570f"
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
