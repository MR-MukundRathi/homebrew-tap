cask "retablet" do
  version "0.1.11"
  sha256 "936d7932638eae60c9614bcd7de156a479672a444a1e200b8416a36a4d7f51cb"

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
