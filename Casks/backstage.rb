cask "backstage" do
  version "0.3.1"
  sha256 "4b166372f2a9a36aeb142b1621836f20db5d8283a62c85e27dd2c64ee8a88e4f"

  url "https://github.com/platret/backstage/releases/download/v#{version}/Backstage-#{version}-macos.zip"
  name "Backstage"
  desc "Hidden second user where AI agents use apps without touching your desktop"
  homepage "https://backstage.alexplatret.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Backstage.app"
  binary "#{appdir}/Backstage.app/Contents/MacOS/backstage"

  uninstall quit: "com.platret.backstage"

  zap trash: [
    "~/.config/backstage.toml",
    "~/Library/Application Support/Backstage",
    "~/Library/Caches/Backstage",
    "~/Library/Preferences/com.platret.backstage.plist",
  ]

  caveats <<~EOS
    Open Backstage from Applications to set it up, or run:
      backstage init

    Backstage updates itself with `backstage update`.

    To uninstall, run `backstage uninstall` first, so the helper is logged out
    and its services are removed, then `brew uninstall --cask --force backstage`.
    `backstage uninstall --remove-helper` also deletes the helper account.
  EOS
end
