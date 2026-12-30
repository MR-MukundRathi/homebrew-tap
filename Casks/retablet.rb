cask "retablet" do
  version "0.1.9"
  sha256 "a96e6dadbd9355e1b7824a7d77b81ec02f5963045c86041070f8bdc73fd28d04"

  url "https://github.com/MR-MukundRathi/retablet-releases/releases/download/v#{version}/Retablet.dmg"
  name "Retablet"
  desc "Turn an old iPad or any tablet browser into a control deck"
  homepage "https://retablet.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Retablet.app"

  zap trash: [
    "~/Library/Application Support/Retablet",
    "~/Library/Preferences/com.retablet.app.plist",
  ]
end
