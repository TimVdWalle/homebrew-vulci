# Phase: Phase 15B CLI, distribution, and quality hardening
class Vulci < Formula
  desc "Reference interpreter for the Vulci programming language"
  homepage "https://github.com/TimVdWalle/vulci-language"
  version "0.17.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.17.0/vulci-0.17.0-macos-arm64"
    sha256 "07b4e2ace22a8098415a9381db028f7a60857a6aae25fa6f3c6ad70d1c42e362"
  else
    url "https://github.com/TimVdWalle/vulci-language/releases/download/v0.17.0/vulci-0.17.0-macos-x64"
    sha256 "e0e7b21071d9b72203fb93efe034cf5c388424409909b949accbcdeeaea71324"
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
