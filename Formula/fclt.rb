class Fclt < Formula
  desc "Build and evolve AI faculties across tools, users, and projects"
  homepage "https://github.com/hack-dance/fclt"
  version "2.36.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hack-dance/fclt/releases/download/v2.36.1/fclt-2.36.1-darwin-arm64"
      sha256 "aa032038e192ee5f24d7b358c7ed1176a1a9678d7ede65bc2a6ad262376b3f8b"
    else
      url "https://github.com/hack-dance/fclt/releases/download/v2.36.1/fclt-2.36.1-darwin-x64"
      sha256 "b8d8c3004c52cf004414dc555da3cd85f00aab0712eeb9990859049e5026caa3"
    end
  end

  on_linux do
    url "https://github.com/hack-dance/fclt/releases/download/v2.36.1/fclt-2.36.1-linux-x64"
    sha256 "f9ead024c4cf1e74bf43fdc01600176ad8f9d940ffa3713a6a4836e7bca3c8e1"
  end

  def install
    bin.install cached_download => "fclt"
    bin.install_symlink "fclt" => "facult"
  end

  test do
    assert_match "fclt", shell_output("#{bin}/fclt --help")
  end
end
