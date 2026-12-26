class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-fff33eaa"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fff33eaa/soll-macos-arm64"
    sha256 "6eaa0076e506d8667fc7795dfd76694c14e22c4ffbba3c36920a52b8c953420a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fff33eaa/soll-linux-arm64"
      sha256 "884d586a6d3f574c0d3320498f71035f30c89fc4fbeaba7cb1735fbe277653e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fff33eaa/soll-linux-x64"
      sha256 "9543cc88b7dd7281b0b542ce71fc6c80b3a0fdbc4777733c60210aa5c8054817"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
