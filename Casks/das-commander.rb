cask "das-commander" do
  version "2.3.0"
  sha256 "82313928c5b8b9d083dbf2be748c14ff3fd273111cdae8757d87dbf5ddc9d4c8"

  url "https://github.com/e-kotov/das-commander/releases/download/v#{version}/DasCommander-#{version}.dmg"
  name "Das Commander"
  desc "Dual-pane file manager"
  homepage "https://github.com/e-kotov/das-commander"

  livecheck do
    url "https://github.com/e-kotov/das-commander.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Das Commander.app"

  postflight_steps do
    # Preserve the release signature: Admin Mode's privileged helper only accepts this app when it is
    # signed by the same Apple Development team.
    run "/usr/bin/codesign",
        args: [
          "--verify",
          "--deep",
          "--strict",
          "-R",
          '=identifier "pro.ekotov.dascommander" and anchor apple generic and ' \
          'certificate leaf[subject.OU] = "2MC7X68AVT" and ' \
          "certificate leaf[field.1.2.840.113635.100.6.1.12] exists",
          "{{appdir}}/Das Commander.app",
        ]
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Das Commander.app"]
  end

  zap trash: [
    "~/Library/Application Support/Das Commander",
    "~/Library/Preferences/pro.ekotov.dascommander.plist",
  ]
end
