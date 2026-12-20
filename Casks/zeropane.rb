cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.3"
  sha256 arm:   "9539a172a587f6357d2eb1e5762bc20d5c30b10a10ede557335e2e2d08125d9b",
         intel: "205541fd2c61a911d2de814340f0575ff01b4d004d7f9fc8fd668f3bdec8cdea"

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
