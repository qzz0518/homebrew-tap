cask "koban" do
  version "0.1.4"
  sha256 "0a6abdd11111198946ac813019d0cce3a6013dbeef868b6548a41e89e0f0e65d"

  url "https://github.com/qzz0518/Koban/releases/download/v#{version}/Koban-#{version}.dmg"
  name "Koban"
  desc "Menu bar ticker for stocks, forex and crypto with a currency converter"
  homepage "https://github.com/qzz0518/Koban"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Koban.app"

  zap trash: "~/Library/Containers/dev.koban.Koban"
end
