cask "das-commander" do
  version "2.8.1"
  sha256 "cd0e08f50e831d062a1b161263851969fb4d6d918029eea59be6f3f9a5cb5116"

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
