cask "logbook" do
  version "0.1.0"
  # Set by the release workflow of alex0ptr/logbook for each new version.
  sha256 "36ddabe3f0fec54fa0dd60c8f6be3dfe0a9bd417b5aca8ecf2a6388f093f8278"

  url "https://github.com/alex0ptr/logbook/releases/download/v#{version}/Logbook-v#{version}-macos-arm64.zip"
  name "Logbook"
  desc "AI ready and simple time tracker for busy people"
  homepage "https://github.com/alex0ptr/logbook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Logbook.app"

  # Logbook is only signed ad hoc, not notarized, so Gatekeeper would block
  # its first start. Removing the quarantine flag lets it open directly.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Logbook.app"]
  end

  # The app is sandboxed: its configuration, logs and database live in its
  # container.
  zap trash: [
    "~/Library/Application Support/dev.alexdoes.logbook",
    "~/Library/Containers/dev.alexdoes.logbook",
  ]
end
