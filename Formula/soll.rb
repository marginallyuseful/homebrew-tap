class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-15a124e3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-15a124e3/soll-macos-arm64"
    sha256 "91b277f10e4fe55b2e867963045cd6cf8696061082bd2a838fadb082d559a6db"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-15a124e3/soll-linux-arm64"
      sha256 "aa20d1f2120e7eaf1e89f655bb5c2a6ff9d7482251ab88b583a02e99d961b1d7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-15a124e3/soll-linux-x64"
      sha256 "5883e8d029f7db4ec58749d7e9911010dfcf20a57d7f8b24acf27a12646880ea"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
