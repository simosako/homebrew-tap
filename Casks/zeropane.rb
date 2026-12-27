cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.4"
  sha256 arm:   "599af00c6c7602cb809000d7c308f87ad69e9de6c76dcd34e3f4bd6d443b7854",
         intel: "91753642feb234a6eeeffec5cbff8bffd0464e4cf4298d3fb7aa4b056a27dc5d"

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
