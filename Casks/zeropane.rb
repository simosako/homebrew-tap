cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.1"
  sha256 arm:   "3d33346e69b2341f1874ff2da624e2a4710eda05cc8a9cfe30dec39dead42c8c",
         intel: "56b5f70e79943ad748ce69e6d28d059a9b49094bda566018097856cc1b7727db"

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
