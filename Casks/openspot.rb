cask "openspot" do
  version "0.1.1"
  sha256 "cb92b4a2d48ffdc4dc42651fa095a0fbb20f2e786c93fb35678bd52f70aec61b"

  url "https://github.com/celishq/openspot/releases/download/v#{version}/Openspot-#{version}.dmg"
  name "Openspot"
  desc "Lightweight launcher, extensible by coding agents"
  homepage "https://github.com/celishq/openspot"

  livecheck do
    url "https://github.com/celishq/openspot/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Openspot.app"

  zap trash: "~/.config/openspot"
end
