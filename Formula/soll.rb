class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-b408dde8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b408dde8/soll-macos-arm64"
    sha256 "2cd64fa7214bd967d62bcbe86dc05fccca18a430ec87e10156d8fcdea62ee3eb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b408dde8/soll-linux-arm64"
      sha256 "283173bd3f325fe7fc6cf961373ff625271429c14b24e7ac3c934c8beada5ac5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b408dde8/soll-linux-x64"
      sha256 "668c1527eb3c3fc61bcacf713ad85619adc3d56ad5fba81c2f4b7d37ccf1b773"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
