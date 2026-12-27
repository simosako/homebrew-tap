cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "692501607ef5e1706c8602ddd765dd45c066ceac31211a35d701851b5860c3d4",
         intel: "3944118fe4bdf90722b8663d51b253938c17fd5f4b914b376958d3c501c2c95a"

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
