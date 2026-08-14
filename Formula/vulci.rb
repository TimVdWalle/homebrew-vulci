# Phase: Phase 15B CLI, distribution, and quality hardening
class Vulci < Formula
  desc "Reference interpreter for the Vulci programming language"
  homepage "https://github.com/TimVdWalle/vulci-language"
  version "0.15.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.15.0/vulci-0.15.0-macos-arm64"
    sha256 "f319bb749363eab4a6544f0a0f237b3cdd34a1412a8856884b9fbca8718c746c"
  else
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.15.0/vulci-0.15.0-macos-x64"
    sha256 "69953ae3a9411ce0d5ab02d2eedb7c6f1e138251f62f3dddbb1a64594c85cddc"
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
