cask "backstage" do
  version "0.3.0"
  sha256 "017b6359171ccb678a41ded3b1a0a5baaee29d9c89979fddb7f59c11d757d1cd"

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
