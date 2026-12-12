cask "nunago-double-commander" do
  arch arm: "aarch64"

  version "1.2.12"
  sha256 arm: "f53bbe00ddb877458751f73d178aaef4be31050378bbe435205ffdd3ccf11496"

  url "https://github.com/doublecmd/doublecmd/releases/download/v#{version}/doublecmd-#{version}.cocoa.#{arch}.dmg"
  name "Double Commander"
  desc "File manager with two panels"
  homepage "https://doublecmd.sourceforge.io/"

  # The macOS build can lag behind other platforms, so follow the official
  # download page's macOS link rather than the latest release.
  livecheck do
    url "https://sourceforge.net/p/doublecmd/wiki/Download/"
    strategy :page_match
    regex(%r{/v?(\d+(?:\.\d+)+)/doublecmd[._-]v?\d+(?:\.\d+)+\.cocoa\.#{arch}\.dmg}i)
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Double Commander.app"

  zap trash: "~/Library/Caches/doublecmd"
end
