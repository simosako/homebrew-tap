cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.2"
  sha256 arm:   "4c1826e8a6007b6a34aafac6326c3154ec82467f814d44802cf15c4894cefc77",
         intel: "4399eeff1df87e46b3c479b3734cc85d9e22ccc9ce7289a912eef4806ffc087c"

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
