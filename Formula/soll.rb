class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-b348dfc7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b348dfc7/soll-macos-arm64"
    sha256 "cf799fbe47b94afff43e170a0451c0906aa9a0fd30e793e9fa6e65598ada4911"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b348dfc7/soll-linux-arm64"
      sha256 "fc2c081f0baa2fc44050dffb92b896a5b294327527c978b4ff84975c47113fb2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b348dfc7/soll-linux-x64"
      sha256 "6c30ec9184abe9c110db3bf636d0b860fbfb09ced9303d2dd1f014ed1d5597d8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
