cask "okular-nightly" do
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "c2a5a9c222d5c31e4dc3fd0f901de53f2e118b1ff9b743d8af3c2ea971ed5d0e",
         intel: "6d7eeb7f9e894b62719d0af18ec819d5dd3a85d3723e268230b5ec40a9ea8225"

  on_arm do
    version "8345"
  end
  on_intel do
    version "8345"
  end

  url "https://cdn.kde.org/ci-builds/graphics/okular/master/macos-#{arch}/okular-master-#{version}-macos-clang-#{arch}.dmg"
  name "Okular Nightly"
  desc "KDE's Universal Document Viewer"
  homepage "https://okular.kde.org/"

  livecheck do
    url "https://cdn.kde.org/ci-builds/graphics/okular/master/macos-#{arch}/"
    regex(/okular-master-(\d+)-macos-clang-#{arch}\.dmg/i)
  end

  depends_on macos: :ventura

  app "okular.app"

  zap trash: [
    "~/Library/Application Support/okular",
    "~/Library/Preferences/okular.plist",
    "~/Library/Preferences/okularpartrc",
    "~/Library/Preferences/okularrc",
    "~/Library/Preferences/org.kde.okular.plist",
  ]

  caveats <<~EOS
    This installs an unsigned nightly build from KDE CI.
    You may need to manually allow it by running
    `xattr -rd com.apple.quarantine /Applications/okular.app`
  EOS
end
