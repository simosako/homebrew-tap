cask "zeropane" do
  version "0.2.5"
  sha256 "f0a7eb0fcf119666b19a460fb28125f2c03e3d8a3c5e85f6a8222e8d8f79605b"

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
