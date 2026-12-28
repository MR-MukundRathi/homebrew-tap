cask "retablet" do
  version "0.1.6"
  sha256 "aa326f2973fe587f6775c0815ccd7cfa12ffde4b2668aa6ead8783083befe3ac"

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
