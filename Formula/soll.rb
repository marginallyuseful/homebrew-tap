class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-2eceeeb4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2eceeeb4/soll-macos-arm64"
    sha256 "5dd2cd44cc4352a63cda10591a0b173afa3bfb102844f9971762805840611a4c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2eceeeb4/soll-linux-arm64"
      sha256 "846bb1cc1df79b3e28862c9cbf1abc58aaa5a925dd0e03541ba327e73a31a785"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2eceeeb4/soll-linux-x64"
      sha256 "07549eb6847a55ceecfd61b11c0ceb5d04f759b7b2cd42e838f771c5859f422c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
