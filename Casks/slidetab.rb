# typed: strict
# frozen_string_literal: true

cask "slidetab" do
  version "1.9.2"
  sha256 "540b49ed108eae42774abea4f1844d2bbf8816228226d2d94efde8818dee80c1"

  # Versioned artifact so an uploaded newer DMG can never break `brew install` with a checksum mismatch.
  url "https://slidetab.app/download/SlideTab-#{version}.dmg"
  name "SlideTab"
  desc "Tactile trackpad window & app switcher with Force Touch haptics"
  homepage "https://slidetab.app/"

  livecheck do
    url "https://slidetab.app/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "SlideTab.app"

  uninstall launchctl:  "com.slidetab.macos",
            quit:       "com.slidetab.macos",
            login_item: "SlideTab"

  # `brew uninstall --zap` removes everything, including the trial anchors that a plain uninstall deliberately keeps.
  zap trash: [
    "~/Library/Application Support/com.slidetab.macos",
    "~/Library/Caches/com.slidetab.macos",
    "~/Library/Logs/SlideTab",
    "~/Library/Preferences/com.slidetab.macos.plist",
    "~/Library/Saved Application State/com.slidetab.macos.savedState",
  ]
end
