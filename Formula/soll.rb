class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ff9979be"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ff9979be/soll-macos-arm64"
    sha256 "1d15f4663424852c5578f5c05819f18443b7c4ef30bcf0af4c083d120cc07ad9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ff9979be/soll-linux-arm64"
      sha256 "fc9c9cdabe59c99f6695513f1c09097926a185f3cc85ba2b61a1f3a87e65eb00"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ff9979be/soll-linux-x64"
      sha256 "213225c9f2e0c1c112fe1ec0e896db62558fa1c02f7fc7db3ad00492571d5825"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
