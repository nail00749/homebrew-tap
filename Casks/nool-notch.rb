cask "nool-notch" do
  version "0.13.0"
  sha256 "12f46d5055fd67d1c8db685b2169772dd5e4d297e0a9cb22893f7aeb854e6415"

  url "https://github.com/nail00749/nool_notch/releases/download/v#{version}/NooLApp-v#{version}-arm64.zip"
  name "NooL App"
  desc "Notch companion for limits, media, calendar, and Jira"
  homepage "https://github.com/nail00749/nool_notch"

  depends_on arch: :arm64
  depends_on formula: "gh"
  depends_on formula: "glab"
  depends_on macos: :sonoma

  app "NooL App.app"

  caveats <<~EOS
    NooL App is currently ad-hoc signed and not notarized.
    Install this release without quarantine:
      brew install --cask --no-quarantine nool-notch
  EOS
end
