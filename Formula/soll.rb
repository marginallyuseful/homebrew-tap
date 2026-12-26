class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-6728cca9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6728cca9/soll-macos-arm64"
    sha256 "bc87e828a802ce47327e986ab38a9576408d194aaa7642df7e2f5eddd9fbd4ed"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6728cca9/soll-linux-arm64"
      sha256 "5c9588a2438c0a3faf80f38474f6378767c43f16eef3313aff162163b4957adf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6728cca9/soll-linux-x64"
      sha256 "2fb0cd1156591964738378ac3855246d06f678a6bfb04843e7dcb979e5cfbbba"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
