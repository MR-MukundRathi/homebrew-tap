cask "retablet" do
  version "0.1.3"
  sha256 "27fdd27f72e7c50eccc14e5bf78367032e16e23ac2695e87b7b8702246e629dd"

  url "https://github.com/MR-MukundRathi/retablet-releases/releases/download/v#{version}/Retablet.dmg",
      verified: "github.com/MR-MukundRathi/retablet-releases/"
  name "Retablet"
  desc "Turn an old iPad or any tablet browser into a control deck for your Mac"
  homepage "https://retablet.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Retablet.app"

  zap trash: [
    "~/Library/Application Support/Retablet",
    "~/Library/Preferences/com.retablet.app.plist",
  ]
end
