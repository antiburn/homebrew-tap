cask "antiburn" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.2"
  sha256 arm:   "18eb86cf6adec9627b9c97aac5eb81e60fce3337223056d9deacd33fd9851437",
         intel: "fa8543114f05d103a74ae3fb02ee9aa469f931c13789c7ae0c2509415148088e"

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
