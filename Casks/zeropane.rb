cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.5"
  sha256 arm:   "62a688f8994de849da2698501caba6538c81b156c9d3a578d18b4cd9c65b41b8",
         intel: "2ab5a8e8ebcc95def696bc51f14849656d9838115f9fa3ea9db3d5364c5d4c0c"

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
