cask "renaski" do
  arch arm: "arm64", intel: "x64"

  version "2.65.0"
  sha256 arm:   "44e01f69a0d7fb4e59ec6604b6d97f97b4befa6c7bcba3f5e5ca0da9a1c254b5",
         intel: "cd4a97eeaeb0ea5a829a552f3263fa6caafb687752e8d4e1f703f3e9853a1214"

  url "https://github.com/kereneyal/renaski/releases/download/v#{version}/Renaski-#{version}-#{arch}.dmg"
  name "Renaski"
  desc "Local-first job search console and application tracker"
  homepage "https://github.com/kereneyal/renaski"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Renaski.app"

  # Normal `brew uninstall --cask renaski` removes only the .app bundle and
  # preserves all local data in ~/Library/Application Support/Renaski Desktop.
  # Only `--zap` deletes desktop app data (legacy `npm start` data in
  # ~/Library/Application Support/Renaski is never touched).
  zap trash: [
    "~/Library/Application Support/Renaski Desktop",
    "~/Library/Caches/io.github.kereneyal.renaski",
    "~/Library/Preferences/io.github.kereneyal.renaski.plist",
    "~/Library/Saved Application State/io.github.kereneyal.renaski.savedState",
  ]
end
