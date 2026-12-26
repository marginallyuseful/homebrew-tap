class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-542c8b0a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-542c8b0a/soll-macos-arm64"
    sha256 "52879f1f693f1e25ae02774e60bc8c3e8e1a92c78757c42230fc9e69384cc0e3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-542c8b0a/soll-linux-arm64"
      sha256 "23d650b281a0b07873ff364335bda1ea93c9a155e71818201a6ad1e6c26e53f1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-542c8b0a/soll-linux-x64"
      sha256 "0dc129b48f518cfbb42870670add8ea1ef9f0ef60f6a15912e1c29c2d204a90d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
