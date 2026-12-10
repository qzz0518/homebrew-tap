cask "koban" do
  version "0.1.5"
  sha256 "fbb47e19b08a08d3b72186c34f8dea29feb7ddad7d51569ad7dff328f322d380"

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
