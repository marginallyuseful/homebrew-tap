class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-6f35dd0e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6f35dd0e/soll-macos-arm64"
    sha256 "5eb3a345c46955faca56ec96a15b98dacad9c7431240d7c5602bc9e4c1c7c9f6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6f35dd0e/soll-linux-arm64"
      sha256 "96634a8a2d8c4403eb978aa7e63d61b3eaf355e338c4d647752a054ce7049a33"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6f35dd0e/soll-linux-x64"
      sha256 "c604279638dca20639d7c6fbd402890eefde335c98ddc1f0d85baa5cdb8aa7a9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
