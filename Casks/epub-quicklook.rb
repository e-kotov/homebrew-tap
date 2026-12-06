cask "epub-quicklook" do
  version "2.0.0"
  sha256 "a75bcb2826c8ed5476e78bef58f15336f07fdb455217431cfd5aa8ef5d9eb772"

  url "https://github.com/cowkoi/epub-quicklook-extension/releases/download/v#{version}/EPUBQuickLook-#{version}.zip"
  name "EPUB Quick Look"
  desc "Quick Look previews for EPUB books, read lazily from the zip"
  homepage "https://github.com/cowkoi/epub-quicklook-extension"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "EPUBQuickLookHost.app"

  postflight_steps do
    # The release is ad-hoc signed and not notarized.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/EPUBQuickLookHost.app"]
  end

  zap trash: "~/Library/Containers/arytek.EPUBQuickLookHost.EPUBQuickLook"

  caveats <<~EOS
    Open EPUBQuickLookHost once so macOS registers its Quick Look extension, then check it with:
      pluginkit -m -p com.apple.quicklook.preview | grep -i EPUBQuickLook
  EOS
end
