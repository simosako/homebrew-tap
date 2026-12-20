cask "zeropane" do
  version "0.2.2"
  sha256 "cafe68bd31d7d0920f8ca40f998309e7fdd931922ea3987f91b2e62b30599ad6"

  url "https://github.com/simosako/zeropane/releases/download/v#{version}/zeropane-#{version}-macos-universal.dmg"
  name "zeropane"
  desc "Lightweight, native macOS dual-pane file manager"
  homepage "https://github.com/simosako/zeropane"

  depends_on macos: :ventura

  app "zeropane.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/zeropane.app"]
  end

  zap trash: [
    "~/Library/Application Support/zeropane",
  ]
end
