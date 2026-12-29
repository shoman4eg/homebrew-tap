class DowelCraft < Formula
  desc "Cabinet furniture design: parts, sheet cutting, drilling, drawings"
  homepage "https://github.com/shoman4eg/dowelcraft"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.7.1/dowel-craft-macos-arm64.tar.gz"
      sha256 "b302c45fdeae51ad2926d2587a3019890ae31257a85020568fd920d6aa78d62e"
    end
    on_intel do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.7.1/dowel-craft-macos-x86_64.tar.gz"
      sha256 "593d4e669d7a205264dc2ef3b6b2f50cafbb36ea347129fe97929dc85af89684"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.7.1/dowel-craft-linux-x86_64.tar.gz"
      sha256 "ec5f97aa0e46b7d496d70a3f9cd951c8f48dd95cc3fadea11c26992614336a42"
    end
  end

  def install
    bin.install "dowel-craft"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dowel-craft --version")
  end
end
