class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-6a0dffd7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6a0dffd7/soll-macos-arm64"
    sha256 "7e8428636163bd8263f2b803078457677d6e15ed06f472630979f5aa2645fc7f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6a0dffd7/soll-linux-arm64"
      sha256 "d52c15db036425b59a490d7e2c83c19e5a2268574036de96d1a382e1dd3e3fe7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6a0dffd7/soll-linux-x64"
      sha256 "5f4a371f06097e3586e84e4ad165c29fb795f9ddaee7a945530a1b9b61a4e73b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
