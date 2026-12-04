cask "rex" do
  version :latest
  sha256 :no_check

  url "https://blob.superlogical.com/download/rex-app/stable/latest.dmg"
  name "Rex"
  desc "Terminal emulator built on libghostty"
  homepage "https://www.superlogical.com/rex"

  auto_updates true
  depends_on macos: :sequoia

  app "Rex.app"

  postflight_steps do
    run "/usr/bin/codesign",
        args: [
          "--verify",
          "--deep",
          "--strict",
          "-R=anchor apple generic and certificate 1[field.1.2.840.113635.100.6.2.6] exists " \
          "and certificate leaf[field.1.2.840.113635.100.6.1.13] exists " \
          "and certificate leaf[subject.OU] = \"AG92C3PT77\"",
          "{{appdir}}/Rex.app",
        ]
  end
end
