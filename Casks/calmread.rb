cask "calmread" do
  version "1.0.0"

  on_arm do
    sha256 "PLACEHOLDER"
    url "https://github.com/raccoonyy/calmread/releases/download/v#{version}/CalmRead-darwin-arm64-#{version}.zip",
        verified: "github.com/raccoonyy/calmread/"
  end
  on_intel do
    sha256 "PLACEHOLDER"
    url "https://github.com/raccoonyy/calmread/releases/download/v#{version}/CalmRead-darwin-x64-#{version}.zip",
        verified: "github.com/raccoonyy/calmread/"
  end

  name "CalmRead"
  desc "A calm and focused document reader for texts, markdown, EPUB, DOCX, and CSV files"
  homepage "https://calmread.app"

  depends_on macos: ">= :monterey"

  app "CalmRead.app"

  zap trash: [
    "~/Library/Application Support/calmread",
    "~/Library/Preferences/com.calmread.app.plist",
  ]
end
