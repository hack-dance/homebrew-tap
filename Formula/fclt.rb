class Fclt < Formula
  desc "Build and evolve AI faculties across tools, users, and projects"
  homepage "https://github.com/hack-dance/fclt"
  version "2.36.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hack-dance/fclt/releases/download/v2.36.0/fclt-2.36.0-darwin-arm64"
      sha256 "9c9916aea84db3788f71d7dbc4081433a87f029eab0291db1583856ef1c4fe30"
    else
      url "https://github.com/hack-dance/fclt/releases/download/v2.36.0/fclt-2.36.0-darwin-x64"
      sha256 "6d1ddcb3962397e95a2640ad7685443fe675e8df0e97a82843f26c1936be7882"
    end
  end

  on_linux do
    url "https://github.com/hack-dance/fclt/releases/download/v2.36.0/fclt-2.36.0-linux-x64"
    sha256 "98ade4db85c31456f57fa4f0f912c0fc0a4b78e37d53c3f85bd25fd984defac8"
  end

  def install
    bin.install cached_download => "fclt"
    bin.install_symlink "fclt" => "facult"
  end

  test do
    assert_match "fclt", shell_output("#{bin}/fclt --help")
  end
end
