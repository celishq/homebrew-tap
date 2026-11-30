cask "openspot" do
  version "0.0.12"
  sha256 "d814299041b53419a5ac25480697d7b09b2b4d383cd1df8a5489f43b38e44db0"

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
