class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-03d7015d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-03d7015d/soll-macos-arm64"
    sha256 "cfbaac383405372635296d0a735345843194eb42b84c599aeacf887a5ce4d4a4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-03d7015d/soll-linux-arm64"
      sha256 "04968e73bddc7ba345ba865797ffb7f9ca0964bf89ffa9b33907648bda8839aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-03d7015d/soll-linux-x64"
      sha256 "6b521f6bf4ce11ffa0c97f708f84a17d4e37aa136cb117e2a792994230498350"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
