class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-fac70ef6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fac70ef6/soll-macos-arm64"
    sha256 "8fac616e04ccfeca8628294e1890fcaaf2e1a392fb547794ce31d86fbe865af5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fac70ef6/soll-linux-arm64"
      sha256 "f625f86b216851c1ff85d6108ce47ecd3e336364a1a06e6fe67dddc14287d6c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fac70ef6/soll-linux-x64"
      sha256 "98a844bb22e5c25b1a806071f81e6c3c755d1977fe9ad7647397b061ddbdba52"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
