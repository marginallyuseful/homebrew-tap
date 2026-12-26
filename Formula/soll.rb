class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-9df433ef"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-9df433ef/soll-macos-arm64"
    sha256 "6f499a6c6e5851c13d722d1bff748314fc14738c4a740b16e747866dce3f25ba"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-9df433ef/soll-linux-arm64"
      sha256 "63fc0869f486720fcf383052ca0929a8ad5b89910da19ee4dbad73535073d7e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-9df433ef/soll-linux-x64"
      sha256 "dea7f7a5cf279000c180e6030c455295907cbcaaf846ddcd5c10b62cfa8516bc"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
