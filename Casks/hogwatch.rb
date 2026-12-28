cask "hogwatch" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "fd8b8274518ae80f8078f09a9a1b43124dccf3e42af8b5f27c9c53e339c15a9c",
         intel: "11f097ff95cbe61dc7dbb4362e185dba718dee5e042a92173f74d39760aae574"

  url "https://github.com/TheLastSheep/hogwatch/releases/download/v#{version}/HogWatch-macos-#{arch}.zip"
  name "HogWatch"
  desc "Native system monitor with 7 themes, 30-day history, and local AI MCP"
  homepage "https://thelastsheep.github.io/hogwatch/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "HogWatch.app"
  binary "#{appdir}/HogWatch.app/Contents/MacOS/HogWatch", target: "hogwatch"

  zap trash: [
    "~/Library/Application Support/HogWatch",
    "~/Library/Preferences/com.hogwatch.mac.plist",
  ]
end
