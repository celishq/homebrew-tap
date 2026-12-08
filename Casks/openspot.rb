cask "openspot" do
  version "0.1.0"
  sha256 "2464b2f30951ff1e866253fcd5732c8e16dacc603220fe3c9579a65b278dcb0c"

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
