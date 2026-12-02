cask "openspot" do
  version "0.0.14"
  sha256 "c1ab7042224c47c81f17315434d8bb5b921cad6b5cc0d29155394360251d6590"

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
