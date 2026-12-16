cask "devsweep" do
  version "1.0.0"
  sha256 "ad8369a5cd1a718e71ffffc8d91a1cf3b0427782bfbdf96221075345ffc8bd5a"

  url "https://github.com/aiventureslab/devsweep/releases/download/v#{version}/DevSweep.dmg"
  name "DevSweep"
  desc "Finds developer caches (Xcode, npm, Homebrew, Docker, node_modules) and moves what you pick to the Trash"
  homepage "https://aiventureslab.github.io/devsweep/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "DevSweep.app"

  zap trash: [
    "~/Library/Application Support/DevSweep",
    "~/Library/Preferences/com.aiventureslab.devsweep.plist",
  ]
end
