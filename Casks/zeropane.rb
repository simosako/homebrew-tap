cask "zeropane" do
  version "0.2.4"
  sha256 "2fe8b66d4052d57c57912bbde1fdda4a307786dae780b6b694ba2291e40dbcbf"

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
