cask "zeropane" do
  version "0.3.1"
  sha256 "f7054661b579cbd3082f8342c1fe935f705f32b7af9922a8109f47404ec54e5e"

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
