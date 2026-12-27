cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "392676703c232ce5cab47eb11511291d5653022e8ffbce32f058ec1bea3be33a",
         intel: "2841caacd9fcee75306b8c3cffbe949e9f7b95b198b1d1ee5a8c5c131dd5af8c"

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
