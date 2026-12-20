class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-d18c58e1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d18c58e1/soll-macos-arm64"
    sha256 "609c39fb49de34282542c14037e92b0f4ecd109eb0b6fb2cfa00ccb97b7430d8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d18c58e1/soll-linux-arm64"
      sha256 "4cb8409cb7d709a6b8028afb72940b1321cebbd1e78b276a02fa11a19fae83e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d18c58e1/soll-linux-x64"
      sha256 "abcf3006b017f2385202dadf156e7d8d48775116b79a8100ea9f2b66c3a3bdcb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
