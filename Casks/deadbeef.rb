cask "deadbeef" do
  version "1.11.0"
  sha256 "399c6dfd30c9c33724d835171976f14d305667bb56fdb7eb00f521013bd5eac7"

  url "https://downloads.sourceforge.net/deadbeef/Builds/#{version}/macOS/deadbeef-#{version}-macos-universal.zip"
  name "DeaDBeeF"
  desc "Modular audio player"
  homepage "https://deadbeef.sourceforge.io/"

  livecheck do
    url :url
    strategy :sourceforge
    regex(%r{url=.*?/Builds/(\d+(?:\.\d+)+)/macOS/deadbeef-\1-macos-universal\.zip}i)
  end

  conflicts_with cask: "deadbeef@nightly"
  depends_on macos: :monterey

  app "DeaDBeeF.app"

  zap trash: [
    "~/Library/Preferences/com.deadbeef.deadbeef.plist",
    "~/Library/Preferences/deadbeef",
    "~/Library/Saved Application State/com.deadbeef.deadbeef.savedState",
  ]
end
