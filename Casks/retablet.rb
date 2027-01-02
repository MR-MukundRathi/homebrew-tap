cask "retablet" do
  version "0.1.10"
  sha256 "1115b6ec03d9336968b8be43f4226ed88a8aa80b49121ba7e9d5a956bc489c3f"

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
