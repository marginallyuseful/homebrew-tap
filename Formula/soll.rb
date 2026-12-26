class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-0897dd9c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0897dd9c/soll-macos-arm64"
    sha256 "8284ddaff268ab79f34c1f8dad402992481d6041e215595e5fcdd0ac8439a66a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0897dd9c/soll-linux-arm64"
      sha256 "e6b139c789c5be79742fbf083a06e2c7f0d3ef723c540bb747edf265a938bf28"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0897dd9c/soll-linux-x64"
      sha256 "7da17e4aade2023ae62c9cb7316a9e01fc3b2b5c0da1aead9fff2732026a3519"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
