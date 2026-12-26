cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "bea618936352562faf6d4caaebe8141c3bd22be2eb57f9cae3635b3c33889512",
         intel: "4e33ebf7a26064422caec1fb9a2014625cbdd3ed4bca44e21ee97872cf176e0a"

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
