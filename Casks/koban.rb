cask "koban" do
  version "0.1.3"
  sha256 "84b79f4996f120755c5671ab10b04edabdfb71af2ef15728202e0b575700fd2b"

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
