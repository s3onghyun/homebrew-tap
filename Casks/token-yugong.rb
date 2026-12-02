cask "token-yugong" do
  version "0.4.0"
  sha256 "8811b25c7721bc0b6e19ee8e1f7a1acba1192f5153d67d45dbd4a8abb0916de8"

  url "https://github.com/s3onghyun/token-yugong/releases/download/v#{version}/TokenYugong-#{version}-macos-universal.zip"
  name "Token Yugong"
  name "우공"
  desc "Pixel-art menu bar pet for AI provider usage limits"
  homepage "https://github.com/s3onghyun/token-yugong"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "TokenYugong.app"

  uninstall quit: "dev.yugongpet.app"

  # ~/.claude/token-pet stays; ~/.claude/settings.json may still run its bridge script.
  zap trash: [
    "~/Library/Application Support/TokenPet",
    "~/Library/Preferences/TokenPet.plist",
  ]

  caveats <<~EOS
    Provider readings require Node.js 22.19+ and quota-axi, installed separately:
      npm install -g quota-axi
    See https://github.com/s3onghyun/token-yugong#set-up-provider-readings

    If you connected a Claude status line in an older version, remove its entry
    from ~/.claude/settings.json before uninstalling.
  EOS
end
