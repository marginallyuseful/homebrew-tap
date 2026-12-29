class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-628ae7c7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-628ae7c7/soll-macos-arm64"
    sha256 "4549b463377020d2d4ac1983877393d8c97778e7df50ecf4e112a46e27672d38"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-628ae7c7/soll-linux-arm64"
      sha256 "938d7038fc9c2615c72ffad21da543152643d31ae0d3f47a93d01b6d3b0c6690"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-628ae7c7/soll-linux-x64"
      sha256 "7316a2d89a4dc9f1d6fb686e332fd86a079b8b3d390aa653c7c8f20304099f0c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
