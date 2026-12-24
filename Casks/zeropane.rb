cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.6"
  sha256 arm:   "eec7ae3f907fa89e9950f8eee1699b94bfbbd56b5576723833452c8235f3438e",
         intel: "a8026a84eaa7f81f445d6a0c75253704d772f881d12dcdcf43ced299fcb417b8"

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
