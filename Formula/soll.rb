class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-8e3494af"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8e3494af/soll-macos-arm64"
    sha256 "ed38a02d10a48fe2a740e9dd17764e1e6207c9ac288bf206a6e82dd1a08080b1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8e3494af/soll-linux-arm64"
      sha256 "f8c609314f8a712fe0e43d849708e95a9e306704bfbed3824684bd652c89bbeb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8e3494af/soll-linux-x64"
      sha256 "18ce01be435c142e4f4449bd65f40a26e66b3544029002298df5f4e23dae05e6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
