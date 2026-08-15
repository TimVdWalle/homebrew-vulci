# Phase: Phase 15B CLI, distribution, and quality hardening
class Vulci < Formula
  desc "Reference interpreter for the Vulci programming language"
  homepage "https://github.com/TimVdWalle/vulci-language"
  version "0.16.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.16.0/vulci-0.16.0-macos-arm64"
    sha256 "eb6996074c5eb992a032c8cb8e562a0e43cc157ad83f8d6441b90d3006a5c181"
  else
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.16.0/vulci-0.16.0-macos-x64"
    sha256 "9a0b0f10792f964755c7cc1b5f33cd45b42d31b939866dab0ec800311b962ac1"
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
