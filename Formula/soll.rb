class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-d07a5f3b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d07a5f3b/soll-macos-arm64"
    sha256 "d2f8b70e0aa4670de8cee0cebac3091ab74e3f0ad78d37b5f8ef670ead40154e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d07a5f3b/soll-linux-arm64"
      sha256 "ea88d2e37834dadb3f2a51181d00ad3dc3213fa8bd3aea74caae43aafd5052fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d07a5f3b/soll-linux-x64"
      sha256 "8554808246d78cc5d2b9bd89b9346c0923840fb280cf3947d1bd5af68a996d15"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
