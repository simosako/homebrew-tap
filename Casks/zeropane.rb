cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.6"
  sha256 arm:   "edd67a4e1f708d9f6d4685e7445c0df1034fabd0a57e27a7ae9a2af2fa097003",
         intel: "d88cad3bf162ea982b4283222cd02737fa9acb1f28738c870a96e255accaf047"

  url "https://github.com/simosako/zeropane/releases/download/v#{version}/zeropane-#{version}-macos-#{arch}.dmg"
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
