class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-1abab0fe"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1abab0fe/soll-macos-arm64"
    sha256 "791ecacdbcd19d280d4471cd0b6450286f2effe59ae6589e9fc738e648c08a0d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1abab0fe/soll-linux-arm64"
      sha256 "1dd4a920289daa5d79a19f96b8ed95a673270546aedaeba4f3fdf90e19ab460a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1abab0fe/soll-linux-x64"
      sha256 "4e76c38c13b8df38c32be4e45a81762fc4e73293cf30d5366c131cb8a012c876"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
