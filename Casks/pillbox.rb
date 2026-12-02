# frozen_string_literal: true

cask "pillbox" do
  version "0.1.2"
  sha256 "55f7325b9afce1027cd17c5bc6a9f4d9e2753590278f58dbcc121d9d5db3f1a2"

  url "https://github.com/eliophan/pillbox/releases/download/v#{version}/Pillbox-#{version}.zip"
  name "Pillbox"
  desc "Show local coding agent activity in the macOS menu bar"
  homepage "https://github.com/eliophan/pillbox"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Pillbox.app"

  # Pillbox is ad hoc signed and not notarized. Clearing quarantine lets it open without a Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Pillbox.app"]
  end

  zap trash: "~/Library/Preferences/com.eliophan.pillbox.plist"
end
