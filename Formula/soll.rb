class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-0db9aa34"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0db9aa34/soll-macos-arm64"
    sha256 "cb853cf6f3f0cc14a5179bb1c204fec85a0d8f0fd8f2490192bb7c71277d72cf"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0db9aa34/soll-linux-arm64"
      sha256 "b6afdb0e5605543d5fd76731c0228c10da5a6c0de87c0f9542399d6928942c04"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0db9aa34/soll-linux-x64"
      sha256 "81d26d5c78b263e4679639fae6114783e16360b97a36ed53125f76d7bb39b1c2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
