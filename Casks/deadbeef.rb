cask "deadbeef" do
  version "1.10.4"
  sha256 "ebc89823695322850b26575bb469b235f8d98aab12e54952c096b5f792f03531"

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
  depends_on :macos

  app "DeaDBeeF.app"

  zap trash: [
    "~/Library/Preferences/com.deadbeef.deadbeef.plist",
    "~/Library/Preferences/deadbeef",
    "~/Library/Saved Application State/com.deadbeef.deadbeef.savedState",
  ]
end
