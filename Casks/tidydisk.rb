cask "tidydisk" do
  version "2.1.1"
  sha256 "52ef43a6745a1111f67ba62bf2b8d7b842b2e5bd2d9f33f3ebccdb44d6c7091d"

  url "https://github.com/prateekcode/tidydisk/releases/download/v#{version}/TidyDisk-#{version}.zip"
  name "TidyDisk"
  desc "Disk cleaner for Mac developers"
  homepage "https://tidydisk.riekapps.com/"

  depends_on macos: :sonoma

  app "TidyDisk.app"

  zap trash: [
    "~/Library/LaunchAgents/com.riekapps.tidydisk.weeklyscan.plist",
    "~/Library/Preferences/com.riekapps.tidydisk.plist",
  ]
end
