class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-72fb9b3c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-72fb9b3c/soll-macos-arm64"
    sha256 "1b81291a129acb97453db7859b37d6aeab0a581544f6b6a99c10956bfc7ce77f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-72fb9b3c/soll-linux-arm64"
      sha256 "0e32789acf99818908621a2d129a955aba3ea8110870a1b80ed33435ddaf1fd3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-72fb9b3c/soll-linux-x64"
      sha256 "c1bfccd93935dc0d44123e5135f88f0c9f3ead17b6ed226f3c6f7545130ecedb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
