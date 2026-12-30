cask "melonbang" do
  version "0.4.4"
  sha256 "51ea5bd55a597e687678b82341abae7ab816f401b0b59c07297791f5a03fb6e0"

  url "https://github.com/shirumesu/MelonBanG/releases/download/v#{version}/MelonBanG-#{version}-macos-arm64.dmg"
  name "MelonBanG"
  desc "Anime tracker and player with danmaku, based on Bangumi"
  homepage "https://github.com/shirumesu/MelonBanG"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MelonBanG.app"

  uninstall quit: "org.melonbang.melonbang"

  zap trash: [
    "~/Library/Application Support/org.melonbang.melonbang",
    "~/Library/Caches/org.melonbang.melonbang",
    "~/Library/HTTPStorages/org.melonbang.melonbang",
    "~/Library/Preferences/org.melonbang.melonbang.plist",
    "~/Library/Saved Application State/org.melonbang.melonbang.savedState",
  ]

  caveats <<~EOS
    MelonBanG 没有经过 Apple 公证，第一次打开会被 macOS 拦下。
    在「系统设置 → 隐私与安全性」点「仍要打开」，或运行：
      xattr -dr com.apple.quarantine "#{appdir}/MelonBanG.app"
  EOS
end
