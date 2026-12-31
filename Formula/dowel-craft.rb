class DowelCraft < Formula
  desc "Cabinet furniture design: parts, sheet cutting, drilling, drawings"
  homepage "https://github.com/shoman4eg/dowelcraft"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.8.0/dowel-craft-macos-arm64.tar.gz"
      sha256 "91ddc5fa73f056e000c129ec4c1ec2b751bc5cb58b82894d7e2f2a279f0f90f2"
    end
    on_intel do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.8.0/dowel-craft-macos-x86_64.tar.gz"
      sha256 "c78de921accecf52e16efc2e2d39ea539291d0316d073a2d21beaffaa07fd00e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.8.0/dowel-craft-linux-x86_64.tar.gz"
      sha256 "7ffa6ad4bbeb25841e32955239fcbca26d2acf55fe2ca9807e25b4288e45f010"
    end
  end

  def install
    bin.install "dowel-craft"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dowel-craft --version")
  end
end
