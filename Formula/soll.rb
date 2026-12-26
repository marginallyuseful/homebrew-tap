class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-f53f0844"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f53f0844/soll-macos-arm64"
    sha256 "b81512246cb6002f07f6600eebae64a7db5a938a4c7de677ef3065e6953b73a2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f53f0844/soll-linux-arm64"
      sha256 "0b201f824ba45d9aa53e63cbc51623d9b78e1e1ad4027cf841345a365cecd070"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f53f0844/soll-linux-x64"
      sha256 "c17d56d3beb97cf689ceab4ff52142c5553aac8909af64ae25126891874dc895"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
