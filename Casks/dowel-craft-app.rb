cask "dowel-craft-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.0"
  sha256 arm:   "2c4545188869e13a741bcee2b2fb37042e0d740f4aa5975c450a0985e99db622",
         intel: "3434b4d8ac11f15e8b05bf478e731fea52caec3e09e19481d71729d650bf2750"

  url "https://github.com/shoman4eg/dowelcraft/releases/download/v#{version}/dowel-craft-macos-#{arch}.tar.gz"
  name "Dowel Craft"
  desc "Cabinet furniture design: parts, sheet cutting, drilling, drawings"
  homepage "https://github.com/shoman4eg/dowelcraft"

  depends_on macos: ">= :big_sur"

  app "dowel-craft-macos-#{arch}/Dowel Craft.app"

  caveats <<~EOS
    Dowel Craft is not notarized by Apple yet. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine "#{appdir}/Dowel Craft.app"
  EOS
end
