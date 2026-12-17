cask "devsweep" do
  version "1.1.0"
  sha256 "be4ad3cbd983b23714d7a17cc268bdb2a79f8d0abde51d3a809bb9df1db59561"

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

  zap trash: "~/Library/Preferences/com.aiventureslab.devsweep.plist"
end
