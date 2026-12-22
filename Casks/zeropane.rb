cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.5"
  sha256 arm:   "43e0817aa949aa1cc690b097630e56b9be4e07b3dd87886c00677ec3999d8d51",
         intel: "47c20637f359ed2b75f037b4dcd1b41e8f6a9f978fca94eb69b7c01a71c0392c"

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
