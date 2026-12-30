cask "arras" do
  version "2.6.0"
  sha256 "84905530ff789eca9995dd874fc518b30d986c66bd469528769117835f4c084b"

  url "https://github.com/yashashwi-s/Arras/releases/download/v#{version}/Arras.dmg"
  name "Arras"
  desc "Desktop photo widgets that keep every picture uncropped"
  homepage "https://tryarras.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Arras ships its own updater, which replaces Arras.app in place. Left greedy,
  # `brew upgrade` would race it and reinstall a version the app already applied.
  auto_updates true
  depends_on macos: :sonoma

  app "Arras.app"

  # Arras is LSUIElement and stays resident, so an upgrade over a running copy would
  # otherwise leave the old process holding the replaced bundle.
  uninstall quit: "com.yashashwi.tableau"

  zap trash: [
    "~/Library/Application Support/PhotoWidget",
    "~/Library/Caches/com.yashashwi.tableau",
    # Pre-2.0 sandboxed builds kept everything here; see StorageMigration.swift.
    "~/Library/Containers/com.yashashwi.tableau",
    "~/Library/HTTPStorages/com.yashashwi.tableau",
    "~/Library/Preferences/com.yashashwi.tableau.plist",
  ]

  caveats <<~EOS
    Arras 2.6.0 is the final version from GitHub and Homebrew. It keeps working,
    but new versions come only from the Mac App Store, where Arras is free:
      https://apps.apple.com/app/id6824271927?pt=129614402&ct=homebrew&mt=12

    To bring your widgets along, choose Move to App Store... from its menu bar icon.
  EOS
end
