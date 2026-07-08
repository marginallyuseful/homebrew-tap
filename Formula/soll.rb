class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-2865054a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2865054a/soll-macos-arm64"
    sha256 "4785409b8276be4da43514b001f2c29e995ae1915728c3193d3dfc98eb10cdec"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2865054a/soll-linux-arm64"
      sha256 "2226b24d54333869f5c729584e7095a714317b187d2c6d8a6544b8e399a6054a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2865054a/soll-linux-x64"
      sha256 "8ba95d6618c66c83c61af048aa71414e5cc1df1aff1d3f69ac0a62a8d6cce7db"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
