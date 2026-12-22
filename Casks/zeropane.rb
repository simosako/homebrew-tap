cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.4"
  sha256 arm:   "5c2c682a11122a64297f14b038a5d824ce2173e8a45b40597eb7b9671685d0c4",
         intel: "86d514bcf8257e504268dea77570aa07d54740f8d375ca8b959bbdd8b2263f95"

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
