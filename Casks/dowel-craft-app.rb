cask "dowel-craft-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.1"
  sha256 arm:   "b302c45fdeae51ad2926d2587a3019890ae31257a85020568fd920d6aa78d62e",
         intel: "593d4e669d7a205264dc2ef3b6b2f50cafbb36ea347129fe97929dc85af89684"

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
