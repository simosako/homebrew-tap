cask "zeropane" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.8"
  sha256 arm:   "12cc9828f2f6b5ad10fd9f5e189e10b96087e20f436b5d94652956107d7807a6",
         intel: "5294c6397fdcda71bf03fe32a0066de303297abc67edcb64a29c27abaf14c235"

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
