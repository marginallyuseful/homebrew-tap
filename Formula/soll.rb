class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-8bbc12a1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8bbc12a1/soll-macos-arm64"
    sha256 "78e8f78c96b3e62bde05fa7fbb1ce2b61c202191264b82e3e5105f6fafcdd6bb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8bbc12a1/soll-linux-arm64"
      sha256 "2c9ae30cfe7fdd2434b83c95fc8753756fa7744326f317241ae4cc80cf121c21"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8bbc12a1/soll-linux-x64"
      sha256 "47df42ee3a6e8891ee2f998c819e095a6a227df204833d2e085437c482458388"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
