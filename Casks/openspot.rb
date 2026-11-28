cask "openspot" do
  version "0.0.11"
  sha256 "84e940aefdb1c49e6e239abe18712b3a6cd9e0871123a6b2053ad971a4377dd5"

  url "https://github.com/celishq/openspot/releases/download/v#{version}/Openspot-#{version}.dmg"
  name "Openspot"
  desc "Lightweight launcher, extensible by coding agents"
  homepage "https://github.com/celishq/openspot"

  livecheck do
    url "https://github.com/celishq/openspot/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Openspot.app"

  zap trash: "~/.config/openspot"
end
