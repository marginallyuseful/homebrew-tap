class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-9fa630ce"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-9fa630ce/soll-macos-arm64"
    sha256 "1d9366d97b986e48414d7f8cd25389e6b050c7b4c2ba781d2684b62e12a65a54"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-9fa630ce/soll-linux-arm64"
      sha256 "56b25494ab7259b5f8705f76c3a806c726e053a80f716dd25a9712bd851b14c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-9fa630ce/soll-linux-x64"
      sha256 "fc7636417304d6be41793d260d183d00f3076d80d2349d6164da0f507db766e4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
