class DowelCraft < Formula
  desc "Cabinet furniture design: parts, sheet cutting, drilling, drawings"
  homepage "https://github.com/shoman4eg/dowelcraft"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.7.0/dowel-craft-macos-arm64.tar.gz"
      sha256 "2c4545188869e13a741bcee2b2fb37042e0d740f4aa5975c450a0985e99db622"
    end
    on_intel do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.7.0/dowel-craft-macos-x86_64.tar.gz"
      sha256 "3434b4d8ac11f15e8b05bf478e731fea52caec3e09e19481d71729d650bf2750"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shoman4eg/dowelcraft/releases/download/v0.7.0/dowel-craft-linux-x86_64.tar.gz"
      sha256 "94ae19e08c4a4cdfe8ae051bb24cda2c7cebf63b5360a0d418c3c736e91010ae"
    end
  end

  def install
    bin.install "dowel-craft"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dowel-craft --version")
  end
end
