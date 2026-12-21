cask "hogwatch" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "0cf3d42a97bd7ab7c124239db550a5abf610482b8ecb581738862f240b8432c1",
         intel: "162d6b6b05d1aa58daa926b93fa5a12f24967053227ddbebedce33c3cf967d5c"

  url "https://github.com/TheLastSheep/hogwatch/releases/download/v#{version}/HogWatch-macos-#{arch}.zip",
      verified: "github.com/TheLastSheep/hogwatch/"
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
