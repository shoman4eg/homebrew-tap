cask "dowel-craft-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.0"
  sha256 arm:   "91ddc5fa73f056e000c129ec4c1ec2b751bc5cb58b82894d7e2f2a279f0f90f2",
         intel: "c78de921accecf52e16efc2e2d39ea539291d0316d073a2d21beaffaa07fd00e"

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
