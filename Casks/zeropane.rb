cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.3"
  sha256 arm:   "04b8ad4672f54290d7436c98c6b5eb988eda5141171a89a1be2d496ef0f81b06",
         intel: "414c102dc48d85e55bba2c3321903325205f60e72269f358791a61fc08d29037"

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
