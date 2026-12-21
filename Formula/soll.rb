class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-3aa6706b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3aa6706b/soll-macos-arm64"
    sha256 "9397198cea3c2a6903e6266e690284b17ad0ca62f4b97113f61f8430b0dfb2db"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3aa6706b/soll-linux-arm64"
      sha256 "469e0914d1f3003829fa575b21a108610d04700e05a44c53b4cc9cc5c6d434b5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3aa6706b/soll-linux-x64"
      sha256 "302063e0dcf0f3ebd9b4d209b52950c3a6bbd35320dd8733f88db47c1eaa9bc8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
