class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-f28cc995"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f28cc995/soll-macos-arm64"
    sha256 "a46b3bc52de499f3850b3faf3af6ce9c2f2c0dba531fdebdd4fb5da3ebf1423c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f28cc995/soll-linux-arm64"
      sha256 "a791e0314128f7d01d709c89874ec808b176af0a17a9b7405a60ef336f295322"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f28cc995/soll-linux-x64"
      sha256 "7e2c67cd0a8dcf933c917e5e3ae8d20136d41d4d5f6e195ddefed8d0aee0300e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
