cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.7"
  sha256 arm:   "39099719956eb49d8cd6a24c7e49a08a4cba21fad21a2189392562c9a95a328d",
         intel: "987cff6f176f66d703ae99e57772949dd9f7e5c719716a31197bc17c32e89f3f"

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
