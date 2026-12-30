cask "retablet" do
  version "0.1.8"
  sha256 "3cacf0b52020a441119fb61fdefde5d5ebc0f3ba4bb79ee3ef9c06e96b7713fc"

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
