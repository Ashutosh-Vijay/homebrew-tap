cask "dataweave-studio" do
  arch arm: "aarch64", intel: "x64"

  version "3.8.0"
  sha256 arm:   "761b5b4ab8f7a8ef9b11d4b1f4074be6c7475ba9e487d3fe957394675a983c84",
         intel: "07033b50f0f32ac276811bc60865541afcbc13e44d4dcc284654bf5cc97d79c3"

  url "https://github.com/Ashutosh-Vijay/DataWeave-Studio/releases/download/v#{version}/DataWeave.Studio_#{version}_#{arch}.dmg"
  name "DataWeave Studio"
  desc "Write, run and debug DataWeave scripts offline"
  homepage "https://github.com/Ashutosh-Vijay/DataWeave-Studio"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "DataWeave Studio.app"

  # The app is ad-hoc signed, not notarized (no Apple Developer account), so
  # macOS would call the quarantined download "damaged". Clear the flag.
  postflight_steps do
    run "xattr", args: ["-cr", "{{appdir}}/DataWeave Studio.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.dwstudio.desktop",
    "~/Library/Caches/com.dwstudio.desktop",
    "~/Library/Preferences/com.dwstudio.desktop.plist",
    "~/Library/Saved Application State/com.dwstudio.desktop.savedState",
    "~/Library/WebKit/com.dwstudio.desktop",
  ]
end
