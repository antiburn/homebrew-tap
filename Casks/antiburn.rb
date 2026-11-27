cask "antiburn" do
  arch arm: "aarch64", intel: "x64"

  version "0.12.1"
  sha256 arm:   "400cb52d6181fd06c62485175ec2e350942549964763378f4d3f272ac6bd3bf5",
         intel: "fb159c8270a61cbecc66c7c16c9af1a74e3f7f8a5ffde5b7acf3c9aa2171a226"

  url "https://github.com/antiburn/antiburn/releases/download/antiburn-v#{version}/antiburn_#{version}_#{arch}.dmg"
  name "antiburn"
  desc "Local analysis of AI coding-agent sessions and token use"
  homepage "https://antiburn.com/"

  livecheck do
    url :url
    regex(/^antiburn-v(\d+\.\d+\.\d+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :ventura

  app "antiburn.app"

  uninstall quit: "ai.antiburn.desktop"

  zap trash: [
    "~/Library/Application Support/ai.antiburn.desktop",
    "~/Library/Caches/ai.antiburn.desktop",
    "~/Library/Logs/antiburn",
    "~/Library/WebKit/ai.antiburn.desktop",
  ]
end
