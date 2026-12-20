class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-8945440b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8945440b/soll-macos-arm64"
    sha256 "fb0428ef875e36bb85d7251beee10f44e09c00de77255f3b91d8cd47c88842be"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8945440b/soll-linux-arm64"
      sha256 "4a21ad78982e57aa2d6934e4d956a360567e4eaa5cf00cf6beb229f18273c58f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8945440b/soll-linux-x64"
      sha256 "15a9dca97dfeeb9a5270943cb3bdeea6b9d09e7be6a7a0d10bb379f94adc2859"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
