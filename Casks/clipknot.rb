# typed: false
# frozen_string_literal: true

cask "clipknot" do
  arch arm: "arm64"

  version "0.2.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/JtheGunner/clipknot/releases/download/v#{version}/ClipKnot-#{version}.zip"
  name "ClipKnot"
  desc "Clipboard history in the menu bar with encrypted storage and secret detection"
  homepage "https://github.com/JtheGunner/clipknot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ClipKnot.app"

  zap trash: [
    "~/Library/Application Support/ClipKnot",
    "~/Library/Preferences/li.wuermli.clipknot.plist",
  ]

  caveats <<~EOS
    ClipKnot is not notarised, so macOS blocks the first launch:
    right-click ClipKnot.app in /Applications, choose "Open" and confirm.
    If there is no "Open" button, use System Settings > Privacy & Security > "Open Anyway".

    Then grant the permissions ClipKnot asks for: Accessibility and Automation
    (both optional) and the Keychain approval. They stay valid across updates
    as long as releases are signed with the same certificate and the bundle identifier stays the same.

    Upgrading from Clipkeep: quit Clipkeep first and start ClipKnot once. It copies your history,
    snippets and parked secrets and leaves the Clipkeep data untouched. Do not run
    `brew uninstall --zap clipkeep` before that first start.
  EOS
end
