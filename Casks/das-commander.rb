cask "das-commander" do
  version "2.1.0"
  sha256 "5d392a8e324ccca6f406e69ca76a6270015e6dfe79fe37d0b7f838c4b957f88a"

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
