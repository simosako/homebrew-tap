cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "e7f7e02234f91d22f6deedb507db0b578a20b1813c5bb5211b3867c96e55bc47",
         intel: "333edc25f0ff6a5a2aa419d550433070df2f0ab80d0e64d410a4f71e2f3f9d6b"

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
