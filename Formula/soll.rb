class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-199d4af0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-199d4af0/soll-macos-arm64"
    sha256 "2f261cf70162a48865b9980aa027619e157e18776b65c1309fc3d44ca89e264f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-199d4af0/soll-linux-arm64"
      sha256 "808696b61073261cfe0e991482f8000ee842e2d9bbd42f2231c815392d62377f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-199d4af0/soll-linux-x64"
      sha256 "6a551ad70c9c6fb4ecab11b2f4eba432ce9513b2ca0a14034d7222be8a78790a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
